## Step 2: Deploy Gthulhu

```bash
cd ~/Gthulhu/chart/gthulhu
```

```bash
helm install gthulhu . \
  --create-namespace --namespace gthulhu-system \
  --set manager.image.repository=ghcr.io/gthulhu/gthulhu-api \
  --set manager.image.tag=develop \
  --set monitoring.enabled=true \
  --set monitoring.serviceMonitor.enabled=true \
  --set monitoring.serviceMonitor.labels.release=kube-prometheus-stack \
  --set scheduler.scheduling.enabled=false
```

```bash
kubectl apply -f ~/gthulhu-monitor-service.yaml
```

```bash
kubectl -n gthulhu-system rollout status deploy/gthulhu-manager --timeout=180s
```

```bash
kubectl get pods -n gthulhu-system
```

```bash
kubectl get crd podschedulingmetrics.gthulhu.io
```