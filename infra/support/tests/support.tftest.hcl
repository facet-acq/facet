mock_provider "aws" {
  mock_resource "aws_iam_openid_connect_provider" {
    defaults = {
      arn = "arn:aws:iam::000000000000:oidc-provider/token.actions.githubusercontent.com"
    }
  }
}

variables {
  account_id = "000000000000"
  components = ["sample-component"]
}

run "repositories_are_private_and_immutable" {
  command = plan

  assert {
    condition     = aws_ecr_repository.component["sample-component"].name == "facet/sample-component"
    error_message = "Repositories must be named facet/<component>."
  }

  assert {
    condition     = aws_ecr_repository.component["sample-component"].image_tag_mutability == "IMMUTABLE"
    error_message = "Published versions must never be overwritten."
  }

  assert {
    condition     = aws_ecr_repository.component["sample-component"].image_scanning_configuration[0].scan_on_push
    error_message = "Images must be scanned on push."
  }
}

run "only_untagged_images_expire" {
  command = plan

  assert {
    condition = alltrue([
      for rule in jsondecode(aws_ecr_lifecycle_policy.component["sample-component"].policy).rules :
      rule.selection.tagStatus == "untagged"
    ])
    error_message = "Versioned images must never be expired automatically."
  }
}

run "only_main_can_publish" {
  command = apply

  assert {
    condition = jsondecode(aws_iam_role.ci_publisher.assume_role_policy).Statement[0].Condition == {
      StringEquals = {
        "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
        "token.actions.githubusercontent.com:sub" = "repo:facet-acq@30386676/facet@1504641375:ref:refs/heads/main"
      }
    }
    error_message = "Only workflows on main of this repository may assume the publishing role."
  }
}

run "publisher_is_limited_to_facet_repositories" {
  command = plan

  assert {
    condition = alltrue([
      for statement in jsondecode(aws_iam_role_policy.ci_publisher.policy).Statement :
      statement.Resource == "arn:aws:ecr:us-east-2:000000000000:repository/facet/*"
      || statement.Action == "ecr:GetAuthorizationToken"
    ])
    error_message = "Publishing permissions must be limited to facet/* repositories."
  }
}

run "no_components_creates_no_repositories" {
  command = plan

  variables {
    components = []
  }

  assert {
    condition     = length(aws_ecr_repository.component) == 0
    error_message = "Repositories exist only for declared components."
  }
}

run "rejects_invalid_component_names" {
  command = plan

  variables {
    components = ["Not_Valid"]
  }

  expect_failures = [var.components]
}
