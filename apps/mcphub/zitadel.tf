data "zitadel_organizations" "default" {
  is_default = true
}

resource "zitadel_project" "mcphub" {
  name                   = "MCPHub"
  org_id                 = one(data.zitadel_organizations.default.ids)
  project_role_assertion = false
  project_role_check     = true
  has_project_check      = false
}

resource "zitadel_project_role" "access" {
  org_id       = one(data.zitadel_organizations.default.ids)
  project_id   = zitadel_project.mcphub.id
  role_key     = "access"
  display_name = "MCPHub Access"
  group        = "MCPHub"
}

resource "zitadel_application_oidc" "mcphub" {
  project_id = zitadel_project.mcphub.id
  org_id     = one(data.zitadel_organizations.default.ids)

  name                      = "MCPHub"
  redirect_uris             = ["${local.application_url}/api/auth/better/callback/zitadel"]
  response_types            = ["OIDC_RESPONSE_TYPE_CODE"]
  grant_types               = ["OIDC_GRANT_TYPE_AUTHORIZATION_CODE"]
  post_logout_redirect_uris = [local.application_url]
  app_type                  = "OIDC_APP_TYPE_WEB"
  # NONE avoids persisting a creation-time secret in the ZITADEL resource state.
  auth_method_type             = local.bootstrap_oidc_client_secret ? "OIDC_AUTH_METHOD_TYPE_NONE" : "OIDC_AUTH_METHOD_TYPE_POST"
  version                      = "OIDC_VERSION_1_0"
  dev_mode                     = false
  access_token_role_assertion  = false
  id_token_role_assertion      = false
  id_token_userinfo_assertion  = false
  additional_origins           = []
  skip_native_app_success_page = false

}

ephemeral "zitadel_application_oidc_client_secret" "mcphub" {
  count = local.bootstrap_oidc_client_secret || local.rotate_oidc_client_secret ? 1 : 0

  project_id = zitadel_application_oidc.mcphub.project_id
  app_id     = zitadel_application_oidc.mcphub.id
  org_id     = zitadel_application_oidc.mcphub.org_id
}
