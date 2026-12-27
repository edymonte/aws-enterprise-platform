# Optional reference — application instrumentation and automatic injection

**December 27, 2026. Optional, professional reading only; no schedule or completion changes.** This is a conceptual, unexecuted example based on the fictional Customer Portal Node.js API, not a claim about any client's environment.

## The telemetry path
Instrumentation generates telemetry inside a supported application/runtime. A tracer represents a request as a **trace** composed of **spans** (HTTP call, query, etc.); metrics represent aggregate measurements; logs record events. Context propagation connects calls, and log correlation can attach trace/span IDs. An Agent/Collector receives, processes and exports signals; the backend stores, queries and displays them. A dashboard or infrastructure Agent alone does not automatically create application spans.

```mermaid
flowchart LR
  P[Pod template] --> W[Admission webhook selects workload]
  W --> I[Effective pod: injector and tracer settings]
  I --> A[Application runtime emits spans]
  A --> C[Configured Agent / OTel Collector]
  C --> O[APM backend]
```

Three approaches: manual SDK calls/custom spans; automatic instrumentation via runtime bootstrap/wrapper; automatic library injection during workload creation/startup. Auto-instrumentation covers supported runtimes/frameworks and does not guarantee custom business spans. No source code change is often required for backend injection, but runtime configuration and workload recreation may be.

### EKS, ECS and AWS-native options
- EKS uses the same Kubernetes principles as AKS. Datadog SSI can use a mutating admission webhook to select new pods and provide runtime tracer libraries via init containers or CSI as configured. OpenTelemetry Operator uses an Instrumentation resource and annotations. ADOT is an AWS distribution of OpenTelemetry; the CloudWatch Observability EKS add-on can inject ADOT instrumentation for Application Signals in supported workloads. Compare each option before selecting one; avoid double instrumentation.
- ECS Fargate has tasks, not Kubernetes admission webhooks. Use a compatible SDK/runtime bootstrap and Agent/Collector task sidecar or supported integration as appropriate; inspect task definitions, container dependency/order, resource limits, IAM task vs execution role, receiver endpoint and egress. Do not add a daemonset to Fargate. CloudWatch Application Signals/X-Ray, Datadog APM or other compatible backends are alternatives, not prerequisites.
- Existing learning references: [EKS](06-eks.md), [observability](11-observability.md), [Datadog](12-datadog.md), [optional ECS](optional-ecs-fargate.md).

## Flutter versus backend
Flutter mobile/web runs on the client, not in a backend Pod. Datadog's Flutter SDK/plugin is generally included as a dependency and initialized in the app (directly or by an approved build/initialization wrapper), collecting RUM, errors and optionally logs. Kubernetes backend injection does not instrument the mobile app. Confirm whether “injection” refers to build-time SDK setup, runtime injection, backend APM or mobile RUM. Correlate supported client requests to backend traces only for approved hosts, with consent, redaction, safe sampling and no backend API key embedded in the client.

## Future evidence-first troubleshooting (read-only before changes)
1. Confirm the intended environment and target workload; compare desired config with effective Pod/task.
2. Verify injector selection, init container or mounted SDK, and runtime support. Do not collect secrets or full environment values.
3. Confirm tracer initialized and target receiver is reachable. Agent installed does not mean tracer loaded.
4. Generate a controlled request only in an authorized lab; verify specific trace/spans, endpoint, service/env/version, timestamps, sampling and log correlation. Healthy HTTP alone does not prove telemetry delivery.
5. If no spans arrive, isolate injection, startup, traffic, receiver/export, filters and sampling; check dropped/rejected data. If rollout/restart or collection changes are necessary, assess resource/cost, privacy and rollback and obtain explicit approval. No production changes, cloud deployment, secrets or accounts are authorized here.

In AKS/EKS, read-only examples for a confirmed lab context: `kubectl config current-context`, `kubectl get pods -n <namespace>`, `kubectl get pod <pod> -n <namespace> -o jsonpath='{.spec.initContainers[*].name}'`, and `kubectl get mutatingwebhookconfigurations` if authorized. Do not dump full pod manifests/env values. For ECS, inspect approved task definitions and task/sidecar status with authorized read-only AWS CLI/console access; do not print secrets.

**Interview prompt:** “Our infrastructure monitoring is healthy but application traces are missing. How would you diagnose it?” First verify effective instrumentation and initialization, then traffic, receiver/export and the backend's filters, then correlate a controlled request. Explain RUM versus APM.

## Official references
- [Datadog injector behavior](https://docs.datadoghq.com/tracing/guide/injectors/)
- [OpenTelemetry Operator](https://opentelemetry.io/docs/platforms/kubernetes/operator/)
- [Flutter SDK](https://docs.datadoghq.com/real_user_monitoring/setup/install/)
- [EKS Application Signals](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Application-Signals-Enable-EKS.html)
- [OpenTelemetry docs](https://opentelemetry.io/docs/)
