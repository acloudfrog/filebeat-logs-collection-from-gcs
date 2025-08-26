resource "random_pet" "prefix" {
  length = 1
}

locals {
  prefix = random_pet.prefix.id
}



module "log_export" {
  source                 = "terraform-google-modules/log-export/google"
  version                = "~> 10.0"
  destination_uri        = "${module.destination.destination_uri}"
  filter                 = var.filter
  log_sink_name          = "${local.prefix}-logsink-gcs"
  parent_resource_id     = var.project_id
  parent_resource_type   = "project"
  unique_writer_identity = var.unique_writer_identity
}

// change to single region
module "destination" {
  source                   = "terraform-google-modules/log-export/google//modules/storage"
  version                  = "~> 10.0"
  project_id               = var.project_id
  storage_bucket_name      = "${local.prefix}-logsink-bucket"
  log_sink_writer_identity = "${module.log_export.writer_identity}"
  force_destroy            = var.force_destroy_bucket
  lifecycle_rules = [
    {
      action = {
        type = "Delete"
      }
      condition = {
        age        = 30
        with_state = "ANY"
      }
    }
  ]
}