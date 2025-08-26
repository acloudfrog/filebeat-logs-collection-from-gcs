locals {
    project_id = "perfect-crawler-464423-g1"
}

module "logs" {
    source = "../"
    project_id = local.project_id
    filter = <<-EOT
        severity > "INFO"
    EOT
    // for test environments
    force_destroy_bucket = true
}

output bucket_name {
    value = module.logs.bucket_name
}

output service_account_email {
    value = module.logs.service_account_email
}
