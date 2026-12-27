data "zitadel_organizations" "default" {
  is_default = true
}

resource "zitadel_project" "mealie" {
  name                   = "Mealie"
  org_id                 = one(data.zitadel_organizations.default.ids)
  project_role_assertion = true
  project_role_check     = true
  has_project_check      = false
}

resource "zitadel_project_role" "access" {
  org_id       = one(data.zitadel_organizations.default.ids)
  project_id   = zitadel_project.mealie.id
  role_key     = "access"
  display_name = "Mealie Access"
  group        = "Mealie"
}

resource "zitadel_project_role" "admin" {
  org_id       = one(data.zitadel_organizations.default.ids)
  project_id   = zitadel_project.mealie.id
  role_key     = "admin"
  display_name = "Mealie Administrator"
  group        = "Mealie"
}

resource "zitadel_application_oidc" "mealie" {
  project_id = zitadel_project.mealie.id
  org_id     = one(data.zitadel_organizations.default.ids)

  name                        = "Mealie"
  redirect_uris               = ["${local.application_url}/login", "${local.application_url}/login?direct=1"]
  access_token_role_assertion = false
  additional_origins          = []
  response_types = [
    "OIDC_RESPONSE_TYPE_CODE",
  ]
  grant_types = [
    "OIDC_GRANT_TYPE_AUTHORIZATION_CODE",
  ]
  post_logout_redirect_uris = [local.application_url]
  app_type                  = "OIDC_APP_TYPE_WEB"
  # Creating with NONE avoids a creation-time client secret in state.
  auth_method_type             = local.bootstrap_oidc_client_secret ? "OIDC_AUTH_METHOD_TYPE_NONE" : "OIDC_AUTH_METHOD_TYPE_BASIC"
  version                      = "OIDC_VERSION_1_0"
  dev_mode                     = false
  id_token_role_assertion      = true
  id_token_userinfo_assertion  = false
  skip_native_app_success_page = false
}

ephemeral "zitadel_application_oidc_client_secret" "mealie" {
  # Disabled until the application IDs exist from the bootstrap apply.
  count = local.rotate_oidc_client_secret ? 1 : 0

  project_id = zitadel_application_oidc.mealie.project_id
  app_id     = zitadel_application_oidc.mealie.id
  org_id     = zitadel_application_oidc.mealie.org_id

  depends_on = [zitadel_application_oidc.mealie]
}
