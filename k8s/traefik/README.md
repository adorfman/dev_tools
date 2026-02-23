
`helm repo add traefik https://traefik.github.io/charts`

`helm repo update`

`kubectl create namespace traefik`


`openssl req -x509 -nodes -days 365 -newkey ed25519  -keyout tls.key -out tls.crt  -subj "/CN=*.k8s-dev.localhost"`

# 2) Create the TLS secret in the traefik namespace
`kubectl create secret tls local-selfsigned-tls --cert=tls.crt --key=tls.key --namespace traefik`

`helm install traefik traefik/traefik  --namespace traefik --values values.yaml`
