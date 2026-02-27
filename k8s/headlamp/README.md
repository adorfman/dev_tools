
`helm repo add headlamp https://kubernetes-sigs.github.io/headlamp/`

`helm install my-headlamp headlamp/headlamp --namespace kube-system`

`kubectl create token my-headlamp-admin -n kube-system`

`kubectl port-forward -n kube-system service/my-headlamp 8080:80`


1. Get the application URL by running these commands:
  export POD_NAME=$(kubectl get pods --namespace kube-system -l "app.kubernetes.io/name=headlamp,app.kubernetes.io/instance=my-headlamp" -o jsonpath="{.items[0].m
etadata.name}")
  export CONTAINER_PORT=$(kubectl get pod --namespace kube-system $POD_NAME -o jsonpath="{.spec.containers[0].ports[0].containerPort}")
  echo "Visit http://127.0.0.1:8080 to use your application"
  kubectl --namespace kube-system port-forward $POD_NAME 8080:$CONTAINER_PORT
2. Get the token using
  kubectl create token my-headlamp --namespace kube-system
