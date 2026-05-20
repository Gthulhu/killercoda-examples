## Step 5: Create the KEDA ScaledObject

```bash
cat /root/scaledobject.yaml
```

```bash
kubectl apply -f /root/scaledobject.yaml
```

Verify KEDA has registered an HPA on our Deployment:

```bash
kubectl get scaledobject interactive-app-scaler
```

```bash
kubectl get hpa
```