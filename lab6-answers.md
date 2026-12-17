# Lab 6 – Observability, Alerting and Dashboards

## Question 1
Differentiate between Prometheus and Grafana.

Prometheus is a monitoring and alerting system that collects
metrics from applications and exporters, stores time-series
data and evaluates alert rules using PromQL.

Grafana is a visualization platform that connects to data
sources such as Prometheus and presents metrics through
interactive dashboards and graphical panels.

Prometheus primarily handles metric collection and storage,
while Grafana provides visualization and analysis.

## Question 2
Explain how metrics, alerts and dashboards work together.

Metrics provide quantitative information about application
performance, resource utilization and availability.

Alert rules continuously evaluate metrics against predefined
conditions to detect abnormal behaviour. Notifications can
be delivered through an alert management system.

Dashboards visualize these metrics and help engineers
identify performance degradation, investigate failures
and understand infrastructure behaviour.

## Practical Implementation

The monitoring stack consists of:

- Prometheus – Metrics collection
- Grafana – Dashboard visualization
- Node Exporter – System resource metrics
- cAdvisor – Container resource metrics

Six dashboard panels were configured:

1. Request Throughput
2. Response Latency P95
3. HTTP 5xx Error Rate
4. CPU Utilization
5. Memory Utilization
6. Backend Availability

Two alert rules were configured:

- HighResponseLatency
- BackendDown

During incident simulation, the backend was intentionally
stopped. Grafana recorded availability dropping from 1 to 0.
The backend was subsequently restored.

All five verification tests passed with a score of 17/17.
