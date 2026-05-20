# Done!

You wired Gthulhu's eBPF scheduling metrics into KEDA and watched a Deployment
autoscale on **kernel-level** signals instead of CPU%.

Ideas to explore next:

- Replace `voluntary` with `involuntary` ctx switches to scale on scheduling
  contention instead of I/O activity.
- Combine with `wait_time_nanoseconds` to scale on run-queue latency.
- Use the `scaling` block inside `PodSchedulingMetrics` to declaratively bind a
  metric to a `ScaledObject` (see CRD spec).