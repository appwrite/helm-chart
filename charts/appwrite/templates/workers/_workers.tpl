{{/*
Queues Appwrite's workers consume, keyed by their values.yaml name, with the
concurrency Appwrite uses for each (app/config/workers.php) and the storage
they need. In grouped mode, a queue marked optional that no group lists gets
a Deployment of its own, so groups written before Appwrite added it still
render. A queue marked binary has a worker image of its own
(`<tag>-worker-<name>`) and always runs in its own Deployment, in every mode;
groups may still list it, and the chart leaves it out of them. Appwrite ships
those images, and the videos queue, from 2.8.0: an `image.tag` pinned to an
older release keeps mails and executions on the PHP worker and runs no videos
worker.
*/}}
{{- define "appwrite.workers.catalog" -}}
{{- $tag := trimPrefix "v" (include "appwrite.version" .) }}
{{- $current := or (not (regexMatch "^[0-9]+\\.[0-9]+\\.[0-9]+" $tag)) (semverCompare ">=2.8.0-0" $tag) }}
statsUsage: {name: stats-usage, coroutines: 8}
statsResources: {name: stats-resources, coroutines: 1}
webhooks: {name: webhooks, coroutines: 8}
deletes: {name: deletes, coroutines: 8, storage: true}
maintenance: {name: maintenance, coroutines: 1, optional: true}
databases: {name: databases, coroutines: 1}
builds: {name: builds, coroutines: 8, storage: true}
jobs: {name: jobs, coroutines: 8, storage: true}
screenshots: {name: screenshots, coroutines: 4, storage: true}
certificates: {name: certificates, coroutines: 8, storage: true, certbot: true}
executions: {name: executions, coroutines: 8, binary: {{ $current }}}
functions: {name: functions, coroutines: 8}
mails: {name: mails, coroutines: 6, binary: {{ $current }}}
notifications: {name: notifications, coroutines: 1}
alerts: {name: alerts, coroutines: 8, optional: true}
messaging: {name: messaging, coroutines: 1, storage: true}
migrations: {name: migrations, coroutines: 1, storage: true}
{{- if $current }}
videos: {name: videos, coroutines: 1, storage: true, optional: true}
{{- end }}
{{- end }}

{{/*
Worker Deployments to render, as a YAML list. Each item has:
  component   component label and name suffix
  queues      list of queue names, or ["all"]
  values      replicaCount, processes, maxCoroutines, cpuNum, resources, autoscaling
  storage     mounts /storage
  certbot     mounts writable certbot directories
  singleton   consumes the databases queue: one replica, recreated on update
  binary      runs the queue's own worker image instead of `php app/worker.php`
*/}}
{{- define "appwrite.workers.deployments" -}}
{{- $w := .Values.workers }}
{{- $catalog := include "appwrite.workers.catalog" . | fromYaml }}
{{- $byName := dict }}
{{- range $key, $q := $catalog }}
{{- $_ := set $byName $q.name (merge (dict "key" $key) $q) }}
{{- end }}
{{- $out := list }}
{{- $binaries := list }}
{{- range $catalog }}{{ if .binary }}{{ $binaries = append $binaries .name }}{{ end }}{{ end }}
{{- if eq $w.mode "combined" }}
{{- $out = append $out (dict "component" "worker" "queues" (list "all") "values" $w.combined "storage" true "certbot" true "singleton" true) }}
{{- else if eq $w.mode "separate" }}
{{- range $key, $q := $catalog }}
{{- $v := get $w.queues $key | default dict }}
{{- if and $v.enabled (not $q.binary) }}
{{- $values := deepCopy $v }}
{{- $_ := set $values "resources" ($v.resources | default $w.resources) }}
{{- $out = append $out (dict "component" (printf "worker-%s" $q.name) "queues" (list $q.name) "values" $values "storage" ($q.storage | default false) "certbot" ($q.certbot | default false) "singleton" (eq $key "databases")) }}
{{- end }}
{{- end }}
{{- else if eq $w.mode "grouped" }}
{{- range $group, $g := $w.groups }}
{{- $g = merge (dict "queues" list) $g }}
{{- $queues := list }}
{{- range $g.queues }}{{ if not (has . $binaries) }}{{ $queues = append $queues . }}{{ end }}{{ end }}
{{- if $queues }}
{{- $_ := set $g "queues" $queues }}
{{- $storage := false }}
{{- $certbot := false }}
{{- $coroutines := 0 }}
{{- range $g.queues }}
{{- $q := get $byName . | default dict }}
{{- $storage = or $storage ($q.storage | default false) }}
{{- $certbot = or $certbot ($q.certbot | default false) }}
{{- $coroutines = add $coroutines ($q.coroutines | default 1) }}
{{- end }}
{{- $values := deepCopy $g }}
{{- range $key, $default := dict "replicaCount" 1 "processes" 1 }}
{{- if not (hasKey $values $key) }}{{ $_ := set $values $key $default }}{{ end }}
{{- end }}
{{- $_ := set $values "resources" ($g.resources | default $w.resources) }}
{{- if not $g.maxCoroutines }}
{{- /* Several queues share one pool: size it for the sum of their concurrency. */}}
{{- $_ := set $values "maxCoroutines" (max $coroutines 1) }}
{{- end }}
{{- $out = append $out (dict "component" (printf "worker-%s" $group) "queues" $g.queues "values" $values "storage" $storage "certbot" $certbot "singleton" (has "databases" $g.queues)) }}
{{- end }}
{{- end }}
{{- $grouped := list }}
{{- range $w.groups }}{{ $grouped = concat $grouped (.queues | default list) }}{{ end }}
{{- range $key, $q := $catalog }}
{{- if and $q.optional (not $q.binary) (not (has $q.name $grouped)) }}
{{- $values := dict "replicaCount" 1 "processes" 1 "maxCoroutines" $q.coroutines "resources" $w.resources }}
{{- $out = append $out (dict "component" (printf "worker-%s" $q.name) "queues" (list $q.name) "values" $values "storage" ($q.storage | default false) "certbot" ($q.certbot | default false) "singleton" false) }}
{{- end }}
{{- end }}
{{- end }}
{{- range $key, $q := $catalog }}
{{- $v := get $w.queues $key | default dict }}
{{- if and $q.binary $v.enabled }}
{{- $values := deepCopy $v }}
{{- $_ := set $values "resources" ($v.resources | default $w.resources) }}
{{- $out = append $out (dict "component" (printf "worker-%s" $q.name) "queues" (list $q.name) "values" $values "storage" false "certbot" false "singleton" false "binary" true) }}
{{- end }}
{{- end }}
{{- toYaml $out }}
{{- end }}

{{/*
Queue names no worker Deployment consumes. Their jobs pile up in Redis.
*/}}
{{- define "appwrite.workers.unconsumed" -}}
{{- $consumed := list }}
{{- range (include "appwrite.workers.deployments" . | fromYamlArray) }}
{{- if or (gt (int (.values.replicaCount | default 0)) 0) (and .values.autoscaling .values.autoscaling.enabled) }}
{{- $consumed = concat $consumed .queues }}
{{- end }}
{{- end }}
{{- $missing := list }}
{{- if not (has "all" $consumed) }}
{{- range $key, $q := include "appwrite.workers.catalog" . | fromYaml }}
{{- if not (has $q.name $consumed) }}
{{- $missing = append $missing $q.name }}
{{- end }}
{{- end }}
{{- end }}
{{- join ", " (sortAlpha $missing) }}
{{- end }}
