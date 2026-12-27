data "zitadel_organizations" "default" {
  is_default = true
}

resource "zitadel_project" "sparky" {
  name                   = "SparkyFitness"
  org_id                 = one(data.zitadel_organizations.default.ids)
  project_role_assertion = false
  project_role_check     = true
  has_project_check      = false
}

resource "zitadel_project_role" "access" {
  org_id       = one(data.zitadel_organizations.default.ids)
  project_id   = zitadel_project.sparky.id
  role_key     = "access"
  display_name = "SparkyFitness Access"
  group        = "SparkyFitness"
}

resource "zitadel_application_oidc" "sparky" {
  project_id = zitadel_project.sparky.id
  org_id     = one(data.zitadel_organizations.default.ids)

  name                        = "SparkyFitness"
  redirect_uris               = ["${local.application_url}/api/auth/sso/callback/zitadel"]
  access_token_role_assertion = false
  additional_origins          = []
  response_types = [
    "OIDC_RESPONSE_TYPE_CODE",
  ]
  grant_types = [
    "OIDC_GRANT_TYPE_AUTHORIZATION_CODE",
  ]
  post_logout_redirect_uris    = [local.application_url]
  app_type                     = "OIDC_APP_TYPE_WEB"
  auth_method_type             = local.bootstrap_oidc_client_secret ? "OIDC_AUTH_METHOD_TYPE_NONE" : "OIDC_AUTH_METHOD_TYPE_BASIC"
  version                      = "OIDC_VERSION_1_0"
  dev_mode                     = false
  id_token_role_assertion      = false
  id_token_userinfo_assertion  = false
  skip_native_app_success_page = false
}

ephemeral "zitadel_application_oidc_client_secret" "sparky" {
  count = local.bootstrap_oidc_client_secret || local.rotate_oidc_client_secret ? 1 : 0

  project_id = zitadel_application_oidc.sparky.project_id
  app_id     = zitadel_application_oidc.sparky.id
  org_id     = zitadel_application_oidc.sparky.org_id
}
