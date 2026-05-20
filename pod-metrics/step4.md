## Step 4: Apply a PodSchedulingMetrics CR

Now tell Gthulhu to start collecting per-Pod metrics for any Pod labelled
`workload-type=interactive`.

```bash
cat /root/pod-scheduling-metrics.yaml
```

```bash
kubectl apply -f /root/pod-scheduling-metrics.yaml
```

Check that the CR is `Active` and that it has matched our Pod:

```bash
kubectl get psm monitor-interactive -o wide
```

The `MATCHED PODS` column should show `1`. If it stays at `0` for more than 30
seconds, double-check the labels in `interactive-workload.yaml` and in the CR.