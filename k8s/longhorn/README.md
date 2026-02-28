
`helm repo add longhorn https://charts.longhorn.io`


`helm repo update`

`curl -sfL -o longhornctl https://github.com/longhorn/cli/releases/download/v1.8.1/longhornctl-linux-amd64`

`chmod +x longhornctl`

Only run if ansible has set up dependencies already
`./longhornctl --kube-config ~/.kube/config --image longhornio/longhorn-cli:v1.11.0 install preflight`

`./longhornctl check preflight --kube-config ~/.kube/config`

`helm install longhorn longhorn/longhorn --namespace longhorn-system --create-namespace --version 1.11.0`

`kubectl -n longhorn-system get pod`

# port forward to UI Dashboard

`kd -n longhorn-system get svc`

`kd -n longhorn-system get pod`

`kd -n longhorn-system get svc  -o jsonpath='{.spec.selector}'`

`kd -n longhorn-system get svc longhorn-frontend   -o jsonpath='{.spec.selector}'`

`kd -n longhorn-system  get pods -l app=longhorn-ui`

`kd -n longhorn-system  get pod longhorn-ui-7fc9b4667f-xql2z -o wide`

`kd -n longhorn-system  describe pod longhorn-ui-7fc9b4667f-xql2z`

`kd --namespace longhorn-system port-forward longhorn-ui-7fc9b4667f-4qc8j 8090:8000`
