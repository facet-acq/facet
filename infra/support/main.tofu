locals {
  region = "us-east-2"
}

provider "aws" {
  region = local.region

  # Refuse to run against any other account.
  allowed_account_ids = [var.account_id]

  default_tags {
    tags = {
      project     = "facet"
      environment = "support"
      managed_by  = "opentofu"
    }
  }
}
