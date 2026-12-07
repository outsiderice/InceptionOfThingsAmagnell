#!/bin/bash

# first add our custom repo to your local helm repositories
helm repo add headlamp https://kubernetes-sigs.github.io/headlamp/

# now you should be able to install headlamp via helm
helm install my-headlamp headlamp/headlamp --namespace kube-system

#1. Get the application URL by running these commands:
#export POD_NAME=$(kubectl get pods --namespace kube-system -l "app.kubernetes.io/name=headlamp,app.kubernetes.io/instance=my-headlamp" -o jsonpath="{.items[0].metadata.name}")
#export CONTAINER_PORT=$(kubectl get pod --namespace kube-system $POD_NAME -o jsonpath="{.spec.containers[0].ports[0].containerPort}")
#Forwards port
#kubectl --namespace kube-system port-forward $POD_NAME 8080:$CONTAINER_PORT

#2. Get the token using
#  kubectl create token my-headlamp --namespace kube-system

