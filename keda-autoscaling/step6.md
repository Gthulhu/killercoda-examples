## Step 6: Generate load and watch the scale-out

In one terminal, watch replicas in real time:

```bash
kubectl get deploy interactive-app -w
```

In another terminal (open via the `+` button), deploy a load generator that
spawns extra interactive processes inside the cluster:

```bash
kubectl apply -f /root/load-generator.yaml
```

Within ~2-3 polling intervals KEDA's HPA should bump replicas up from `1`
toward `maxReplicaCount=5`. You can confirm via:

```bash
kubectl describe hpa keda-hpa-interactive-app-scaler | tail -30
```

When you're ready to test scale-down:

```bash
kubectl delete -f /root/load-generator.yaml
```

After the `cooldownPeriod` (5 minutes in our spec), replicas should return to 1.