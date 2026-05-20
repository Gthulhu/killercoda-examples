## Step 1: Install kube-prometheus-stack and KEDA

```bash
kubectl create namespace monitoring
```

```bash
helm install kube-prometheus-stack prometheus-community/kube-prometheus-stack \
  --namespace monitoring \
  --set grafana.adminPassword=admin \
  --wait --timeout 5m
```

```bash
kubectl create namespace keda
```

```bash
helm install keda kedacore/keda --namespace keda --wait --timeout 5m
```

Verify:

```bash
kubectl get pods -n keda
```