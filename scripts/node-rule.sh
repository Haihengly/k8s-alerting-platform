#!/usr/bin/env bash

kubectl apply -f ../rules/node/node-memory.yml
kubectl apply -f ../rules/node/node-cpu.yml
kubectl apply -f ../rules/node/node-disk.yml
