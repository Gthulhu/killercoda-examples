# Autoscale a workload using Gthulhu's per-Pod scheduling metrics

In this scenario you'll wire Gthulhu's eBPF-derived metrics into **KEDA** so the
cluster can horizontally scale a workload based on **kernel scheduling
behaviour**, not just CPU%.

Pipeline:

```text
eBPF tracepoints -> Gthulhu monitor -> Prometheus -> KEDA -> HPA -> Deployment
```

We'll trigger scale-out using the rate of **voluntary context switches**, a
proxy for I/O-bound / interactive workload pressure.

> Expected runtime: ~20 minutes.