variable "project_id" {
  description = "The project ID to host the log export."
  type        = string
}

variable default_region {
    default = "europe-west2"
}

variable "filter" {
  description = "The filter of the log export."
  type        = string
}

variable "unique_writer_identity" {
  description = "Whether to create a unique writer identity for the log export."
  type        = bool
  default     = true
}

variable "force_destroy_bucket" {
  description = "Whether to force the destruction of the bucket."
  type        = bool
  default     = false
}
