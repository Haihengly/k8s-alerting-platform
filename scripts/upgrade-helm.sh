helm upgrade monitoring prometheus-community/kube-prometheus-stack \
  -n monitoring \
  -f ../alertmanager/routes.yml \
  -f ../alertmanager/receivers.yml \
  -f ../alertmanager/templates-mount.yml \
  --set grafana.replicas=1