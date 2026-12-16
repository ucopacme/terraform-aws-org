locals {
  # Principals exempt from the us-east-2 / us-west-1 deny in the "regions" SCP.
  # Generic entries live here; account-specific ARNs are supplied by the caller
  # through var.region_exempt_principals.
  region_exempt_principals = concat(
    [
      "arn:aws:iam::*:role/AWSCloudFormationStackSetExecutionRole",
      "arn:aws:iam::*:role/CloudCustodian*",
      "arn:aws:iam::*:role/DatadogIntegrationRole",
      "arn:aws:iam::*:role/aws-reserved/sso.amazonaws.com/us-west-2/AWSReservedSSO_finops_*",
      "arn:aws:iam::*:role/aws-reserved/sso.amazonaws.com/us-west-2/AWSReservedSSO_full_*",
      "arn:aws:iam::*:role/aws-reserved/sso.amazonaws.com/us-west-2/AWSReservedSSO_ro_*",
      "arn:aws:iam::*:role/aws-reserved/sso.amazonaws.com/us-west-2/AWSReservedSSO_rw_*",
      "arn:aws:iam::*:role/awsauth/service/guardduty/ManageGuardDuty*",
    ],
    var.region_exempt_principals,
  )
}
