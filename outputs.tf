output "bucket_name" {
  description = "The name of the GCS bucket."
  value       = module.destination.resource_name
}

output "service_account_email" {
  description = "The email of the service account."
  value       = google_service_account.beat_service_account.email
}
