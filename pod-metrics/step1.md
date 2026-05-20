## Step 1: Verify the cluster and install kube-prometheus-stack

First, confirm the single-node cluster is up:

```bash
kubectl get nodes
```

Create a dedicated namespace and install kube-prometheus-stack (Prometheus +
Grafana + node-exporter). Gthulhu's `ServiceMonitor` will register itself here
later.

```bash
kubectl create namespace monitoring
```

```bash
helm install kube-prometheus-stack prometheus-community/kube-prometheus-stack \
  --namespace monitoring \
  --set grafana.adminPassword=admin \
  --wait --timeout 5m
```

Verify all Prometheus operator pods are `Running`:

```bash
kubectl get pods -n monitoring
```

The Prometheus service we'll target later is
`prometheus-kube-prometheus-prometheus.monitoring:9090`.