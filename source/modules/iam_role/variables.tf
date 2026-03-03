variable "roles" {
  description = "Map of IAM roles and their required policies"
  type = map(object({
    role_name = string
    policies  = list(string)
  }))
}

variable "tags" {
  description = "Tags to apply to IAM roles"
  type        = map(string)
  default     = {}
}
