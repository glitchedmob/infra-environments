terraform_binary = "tofu"

remote_state {
  backend = "s3"

  config = {
    bucket         = "levizitting-infra-tf-state"
    key            = "environments/${path_relative_to_include()}/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

exclude {
  if      = true
  actions = ["apply", "destroy"]
  no_run  = true
}
