## Step 5: Create the KEDA ScaledObject

```bash
cat ~/scaledobject.yaml
```

```bash
kubectl apply -f ~/scaledobject.yaml
```

Verify KEDA has registered an HPA on our Deployment:

```bash
kubectl get scaledobject interactive-app-scaler
```

```bash
kubectl get hpa
```