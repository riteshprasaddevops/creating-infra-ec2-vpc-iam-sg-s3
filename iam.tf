resource "aws_iam_user" "user" {
  name = var.user-name
}
resource "aws_iam_policy" "user_policy" {
  name        = "${var.user-name}-policy"
  description = "Policy for ${var.user-name}"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "administrator:*"
        ]

        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}