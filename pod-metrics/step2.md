## Step 2: Deploy Gthulhu via Helm

The Gthulhu chart lives in the main `Gthulhu` repository under `chart/gthulhu`.
The `background.sh` already cloned it to `~/Gthulhu`.

Install Gthulhu (scheduler DaemonSet, manager, sidecar API, monitor):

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

Expose the scheduler's monitor port through a dedicated service. This gives
Prometheus a stable target for `gthulhu_pod_*` metrics.

```bash
kubectl apply -f ~/gthulhu-monitor-service.yaml
```

Wait for the manager to become Ready. The scheduler pod may restart if the lab
kernel does not support `sched_ext`, but the monitor endpoint can still be
inspected independently.

```bash
kubectl -n gthulhu-system rollout status deploy/gthulhu-manager --timeout=180s
```

Confirm pods are running:

```bash
kubectl get pods -n gthulhu-system
```

Confirm the CRD was installed:

```bash
kubectl get crd podschedulingmetrics.gthulhu.io
```

If the scheduler pod is in `CrashLoopBackOff`, the Killercoda kernel may not
support `sched_ext`. The metrics monitor itself only needs BTF + kernel
tracepoints, so this lab keeps working even if the `gthulhu-scheduler` pod is
unhealthy.