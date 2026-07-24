# role-assignment

Grants a user a role across one or more OpenStack projects. Project names are
resolved to IDs at plan time, so callers work with human-readable names.

## Usage

```hcl
module "grant" {
  source = "../../modules/role-assignment"

  user_id       = var.user_id
  project_names = ["team-a", "team-b", "team-c"]
  role_name     = "member"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| user_id | ID of the user to grant the role to | `string` | n/a | yes |
| project_names | Project names to grant access to | `list(string)` | n/a | yes |
| role_name | Role to assign | `string` | `"member"` | no |

## Outputs

| Name | Description |
|------|-------------|
| assignments | Map of project name to project ID and assignment ID |
| project_count | Number of projects granted |
