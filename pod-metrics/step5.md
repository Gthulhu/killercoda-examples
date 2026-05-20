## Step 5: Query metrics via REST API and Prometheus

### 5.1 REST API (sidecar)

The Gthulhu manager exposes the runtime metrics endpoint on port `8080`.
Forward it locally:

```bash
kubectl -n gthulhu-system port-forward svc/gthulhu-manager 8080:8080 >/tmp/pf-api.log 2>&1 &
```

```bash
sleep 3
```

Run the helper script to fetch a JWT and call `/pod-scheduling-metrics/runtime`:

```bash
bash /root/get-runtime-metrics.sh
```

You should see a JSON entry for `test-interactive-pod` containing
`voluntaryCtxSwitches`, `cpuTimeNs`, etc.

### 5.2 Prometheus

Forward the Prometheus UI:

```bash
kubectl -n monitoring port-forward svc/kube-prometheus-stack-prometheus 9090:9090 >/tmp/pf-prom.log 2>&1 &
```

```bash
sleep 3
```

Run a PromQL query from the CLI:

```bash
curl -sG --data-urlencode \
  'query=rate(gthulhu_pod_voluntary_ctx_switches_total{pod_name="test-interactive-pod"}[1m])' \
  http://localhost:9090/api/v1/query | jq .
```

A non-zero value confirms eBPF is recording voluntary context switches for our
Pod.

Tip: open `http://localhost:9090` from the Killercoda tab on the right to use
the Prometheus UI directly.