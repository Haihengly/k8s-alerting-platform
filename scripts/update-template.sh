#!/usr/bin/env bash

kubectl -n monitoring create secret generic alertmanager-templates \
  --from-file=../alertmanager/templates/default.tmpl \
  --from-file=../alertmanager/templates/node.tmpl \
  --from-file=../alertmanager/templates/pod.tmpl \
  --from-file=../alertmanager/templates/summary.tmpl \
  --from-file=../alertmanager/templates/memory.tmpl \
  --from-file=../alertmanager/templates/cpu.tmpl \
  --from-file=../alertmanager/templates/disk.tmpl \
  --from-file=../alertmanager/templates/node-resource.tmpl \
  --from-file=../alertmanager/templates/datetime.tmpl \
  --from-file=../alertmanager/templates/telegram.tmpl \
  --dry-run=client -o yaml | kubectl apply -f -

# kubectl -n monitoring create secret generic alertmanager-templates \
#   --from-file=../alertmanager/templates \
#   --dry-run=client -o yaml | kubectl apply -f -


#restart alertmanager to apply new templates
kubectl -n monitoring rollout restart sts/alertmanager-monitoring-kube-prometheus-alertmanager