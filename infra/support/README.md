# Support environment

OpenTofu configuration for shared services in commercial AWS (`us-east-2`):

- One private ECR repository per component, named `facet/<component>`
- GitHub Actions sign-in through OIDC, limited to the `main` branch
- The role CI uses to publish images

## Usage

Create `terraform.tfvars` in this directory. Git ignores it, and the account
number must never be committed.

```hcl
account_id = "<12-digit account number>"
```

Then, with AWS credentials for that account:

```sh
tofu init
tofu test
tofu plan
tofu apply
```

`tofu test` uses a mocked provider and needs no AWS access.

State is local for now. It contains the account number and is ignored by Git.

An AWS account can hold only one OIDC provider for GitHub. If the account
already has one, import it before applying:

```sh
tofu import aws_iam_openid_connect_provider.github <provider ARN>
```
