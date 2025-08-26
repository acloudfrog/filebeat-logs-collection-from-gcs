# route-gcp-logs-to-third-party

Terraform project to route GCP logs to a third-party service.

In this post we are going to explore how to send logs from GCP Logging service to a GCS bucket and pull the Logs
using the Filebeat agent running on Kubernetes cluster.

Sometimes, the log processing is needed outside GCP. In this case we are going to use the popular engine ElasticSearch
to pull, process and query the data, using the Filebeat agent and its GCS module

<!-- BEGIN_TF_DOCS -->
<!-- END_TF_DOCS -->
