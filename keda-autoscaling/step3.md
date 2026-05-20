## Step 3: Deploy the target Deployment

```bash
cat /root/interactive-deployment.yaml
```

```bash
kubectl apply -f /root/interactive-deployment.yaml
```

```bash
kubectl rollout status deploy/interactive-app --timeout=120s
```

Confirm it starts with exactly 1 replica:

```bash
kubectl get deploy interactive-app
```