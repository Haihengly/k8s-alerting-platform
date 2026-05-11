#!/usr/bin/env bash

#check if the secret is updated
kubectl -n monitoring get secret alertmanager-templates

#check if the templates are mounted in the alertmanager pod
kubectl -n monitoring exec -it sts/alertmanager-monitoring-kube-prometheus-alertmanager -- \
  ls -lah /etc/alertmanager/custom-templates