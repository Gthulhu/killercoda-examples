## Step 4: Enable metric collection for the Deployment

```bash
kubectl apply -f /root/pod-scheduling-metrics.yaml
```

```bash
kubectl get psm monitor-interactive-deploy -o wide
```

Wait ~15 seconds for the eBPF collector to publish at least one sample, then
sanity-check the Prometheus side:

```bash
kubectl -n monitoring port-forward svc/kube-prometheus-stack-prometheus 9090:9090 >/tmp/pf-prom.log 2>&1 &
```

```bash
sleep 3
```

```bash
curl -sG --data-urlencode \
  'query=rate(gthulhu_pod_voluntary_ctx_switches_total{namespace="default"}[1m])' \
  http://localhost:9090/api/v1/query | jq '.data.result'
```

You should see at least one entry with a non-zero `value[1]`.