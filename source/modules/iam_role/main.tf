
data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}


resource "aws_iam_policy" "policies" {
  for_each = toset(flatten([
    for role in var.roles : role.policies
  ]))

  name   = replace(each.value, ".json", "") # policy name (remove .json)
  policy = file("${path.root}/../policies/${each.value}")
}

resource "aws_iam_role" "lambda_role" {
  for_each = var.roles

  name               = each.value.role_name
  assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json

  tags = var.tags
}

# 3. Attach required policies to each role
resource "aws_iam_role_policy_attachment" "role_policy_attachments" {
  for_each = {
    for role_key, role in var.roles : role_key => role
  }

  role       = aws_iam_role.lambda_role[each.key].name
  policy_arn = aws_iam_policy.policies[each.value.policies[0]].arn
}

# 4. Attach additional policies (if more than 1 per role)
resource "aws_iam_role_policy_attachment" "extra_policy_attachments" {
  for_each = {
    for pair in flatten([
      for role_key, role in var.roles : [
        for policy_file in slice(role.policies, 1, length(role.policies)) : {
          role_key    = role_key
          role_name   = role.role_name
          policy_file = policy_file
        }
      ]
    ]) : "${pair.role_key}-${pair.policy_file}" => pair
  }

  role       = aws_iam_role.lambda_role[each.value.role_key].name
  policy_arn = aws_iam_policy.policies[each.value.policy_file].arn
}
