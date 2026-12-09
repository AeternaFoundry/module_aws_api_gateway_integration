variable "api_gateway_integrations" {
  description = <<EOT
Map of api_gateway_integrations, attributes below
Required:
    - http_method
    - resource_id
    - rest_api_id
    - type
Optional:
    - cache_key_parameters
    - cache_namespace
    - connection_id
    - connection_type
    - content_handling
    - credentials
    - integration_http_method
    - integration_target
    - passthrough_behavior
    - region
    - request_parameters
    - request_templates
    - response_transfer_mode
    - timeout_milliseconds
    - uri
    - tls_config (block):
        - insecure_skip_verification (optional)
EOT

  type = map(object({
    http_method             = string
    resource_id             = string
    rest_api_id             = string
    type                    = string
    cache_key_parameters    = optional(set(string))
    cache_namespace         = optional(string)
    connection_id           = optional(string)
    connection_type         = optional(string)
    content_handling        = optional(string)
    credentials             = optional(string)
    integration_http_method = optional(string)
    integration_target      = optional(string)
    passthrough_behavior    = optional(string)
    region                  = optional(string)
    request_parameters      = optional(map(string))
    request_templates       = optional(map(string))
    response_transfer_mode  = optional(string)
    timeout_milliseconds    = optional(number)
    uri                     = optional(string)
    tls_config = optional(object({
      insecure_skip_verification = optional(bool)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_gateway_integrations : (
        contains(["ANY", "DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"], v.http_method)
      )
    ])
    error_message = "must be one of: \"ANY\", \"DELETE\", \"GET\", \"HEAD\", \"OPTIONS\", \"PATCH\", \"POST\", \"PUT\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_gateway_integrations : (
        v.integration_http_method == null || (contains(["ANY", "DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"], v.integration_http_method))
      )
    ])
    error_message = "must be one of: \"ANY\", \"DELETE\", \"GET\", \"HEAD\", \"OPTIONS\", \"PATCH\", \"POST\", \"PUT\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_gateway_integrations : (
        v.passthrough_behavior == null || (contains(["WHEN_NO_MATCH", "WHEN_NO_TEMPLATES", "NEVER"], v.passthrough_behavior))
      )
    ])
    error_message = "must be one of: \"WHEN_NO_MATCH\", \"WHEN_NO_TEMPLATES\", \"NEVER\""
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

