## Step 3: Run the interactive workload

Deploy a Pod that voluntarily yields the CPU ~100 times per second. This gives
us a clean signal in `voluntary_ctx_switches`.

The file `/root/interactive-workload.yaml` was preloaded into your environment.
Inspect it:

```bash
cat /root/interactive-workload.yaml
```

Apply it:

```bash
kubectl apply -f /root/interactive-workload.yaml
```

Wait for it to become Ready:

```bash
kubectl wait --for=condition=Ready pod/test-interactive-pod --timeout=120s
```