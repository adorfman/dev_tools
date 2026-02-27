
`helm repo add longhorn https://charts.longhorn.io`


`helm repo update`

`curl -sfL -o longhornctl https://github.com/longhorn/cli/releases/download/v1.8.1/longhornctl-linux-amd64`

`chmod +x longhornctl`

`./longhornctl check preflight --kube-config ~/.kube/config`

`helm install longhorn longhorn/longhorn --namespace longhorn-system --create-namespace --version 1.11.0`

`kubectl -n longhorn-system get pod`
