locals {
  iam_roles_with_policies = {
    for role_key, role in var.roles : role_key => {
      role_name    = role.role_name
      policy_files = role.policies
      policy_jsons = [
        for policy_file in role.policies :
        {
          file_name  = trimsuffix(basename(policy_file), ".json")
          json       = file("${path.root}/../policies/${policy_file}")
        }
      ]
    }
  }

  # Flattened map of role+policy combinations for creating/attaching
  role_policy_map = {
    for pair in flatten([
      for role_key, role in local.iam_roles_with_policies : [
        for p in role.policy_jsons : {
          key         = "${role_key}-${p.file_name}"
          role_key    = role_key
          role_name   = role.role_name
          policy_name = p.file_name 
          policy_json = p.json
        }
      ]
    ]) : pair.key => pair
  }
}
