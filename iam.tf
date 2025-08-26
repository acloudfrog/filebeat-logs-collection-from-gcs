resource "google_service_account" "beat_service_account" {
  account_id   = "${local.prefix}-beat"
  display_name = "Service Account used by Filebeat to pull the Logs"
}


resource "google_storage_bucket_iam_member" "beat_service_account_binding" {
  bucket = module.destination.resource_name
  role = "roles/storage.objectUser"
  member =  "serviceAccount:${google_service_account.beat_service_account.email}"
}