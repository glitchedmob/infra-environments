data "aws_caller_identity" "current" {}

resource "aws_iam_user" "ses" {
  name = "sparky-ses-smtp"
  path = "/applications/levizitting-com/"

  tags = {
    Application    = "SparkyFitness"
    Environment    = "production"
    ManagedBy      = "OpenTofu"
    SESFromAddress = local.ses_from_address
  }
}

resource "aws_iam_user_policy_attachment" "ses" {
  user       = aws_iam_user.ses.name
  policy_arn = local.ses_policy_arn
}

resource "aws_iam_access_key" "ses" {
  user = aws_iam_user.ses.name

  depends_on = [aws_iam_user_policy_attachment.ses]
}
