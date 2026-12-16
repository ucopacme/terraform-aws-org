variable "enabled_ous" {
  type        = bool
  description = "to create Organization OUs"
  default     = false
}
variable "accounts" {
  description = "map of managed accounts"
  type = map(object({
    email          = string,
    billing_access = string,
    name           = string,
    ou             = string,
    parent_id      = string,
    tags           = map(string)
    })
  )
}

variable "region_exempt_principals" {
  type        = list(string)
  default     = []
  description = "Additional principal ARNs (account-specific) exempt from the us-east-2 and us-west-1 deny in the regions SCP. Appended to the generic exemptions defined in locals.tf."
}

variable "name" {
  description = "Resource name"
  type        = string
}
variable "tags" {
  default     = {}
  description = "A map of tags to add to all resources"
  type        = map(string)
}


