# Per-Pod Scheduling Metrics with Gthulhu

Gthulhu is a `sched_ext` based Linux scheduler that can additionally expose
per-Pod **kernel scheduling metrics** via eBPF tracepoints (`sched_switch`,
`sched_process_exit`). In this scenario you will:

- Deploy Gthulhu on a single-node Kubernetes cluster.
- Run an **interactive-style workload** that frequently yields the CPU.
- Use the `PodSchedulingMetrics` CRD to tell Gthulhu *which* Pods to observe.
- Inspect the collected counters through the REST API and Prometheus.

> Expected runtime: ~15 minutes.