
`helm repo add headlamp https://kubernetes-sigs.github.io/headlamp/`

`helm install my-headlamp headlamp/headlamp --namespace kube-system`

`kubectl create token my-headlamp-admin -n kube-system`

`kubectl port-forward -n kube-system service/my-headlamp 8080:80`


