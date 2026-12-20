variable "account_id" {
  description = "AWS account for the support environment. Set it in terraform.tfvars, which is ignored by Git."
  type        = string

  validation {
    condition     = can(regex("^[0-9]{12}$", var.account_id))
    error_message = "account_id must be exactly 12 digits."
  }
}

variable "components" {
  description = "Components that publish images. Each gets a repository named facet/<component>."
  type        = set(string)
  default     = []

  validation {
    condition     = alltrue([for name in var.components : can(regex("^[a-z][a-z0-9]*(-[a-z0-9]+)*$", name))])
    error_message = "Component names must be lowercase words separated by single hyphens."
  }
}
