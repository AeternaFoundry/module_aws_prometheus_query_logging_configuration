variable "prometheus_query_logging_configurations" {
  description = <<EOT
Map of prometheus_query_logging_configurations, attributes below
Required:
    - workspace_id
Optional:
    - region
    - destination (block):
        - cloudwatch_logs (optional, block):
            - log_group_arn (required)
        - filters (optional, block):
            - qsp_threshold (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    workspace_id = string
    region       = optional(string)
    destination = optional(list(object({
      cloudwatch_logs = optional(list(object({
        log_group_arn = string
      })))
      filters = optional(list(object({
        qsp_threshold = number
      })))
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

