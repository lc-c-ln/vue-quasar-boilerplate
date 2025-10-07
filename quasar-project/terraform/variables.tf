# Contains input variable definitions for this configuration.
variable "aws_region" {
  description = "The AWS region to create resources in."
  type        = string
  default     = "ap-northeast-2"
}

variable "app_name" {
  description = "The name of the application, used for tagging and resource naming."
  type        = string
  default     = "quasar-boilerplate"
}
