module "oauth2-grafana" {
  source             = "./oauth2_application"
  name               = "Grafana"
  icon_url           = "https://raw.githubusercontent.com/grafana/grafana/main/public/img/icons/mono/grafana.svg"
  launch_url         = "https://grafana.exelent.click"
  description        = "Infrastructure graphs"
  newtab             = true
  group              = "Infrastructure"
  auth_groups        = [authentik_group.infrastructure.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_grafana.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_grafana.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://grafana.exelent.click/login/generic_oauth"]
}

module "oauth2-paperless" {
  source             = "./oauth2_application"
  name               = "Paperless"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/paperless.svg"
  launch_url         = "https://paperless.exelent.click"
  description        = "Documents"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_paperless.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_paperless.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://paperless.exelent.click/accounts/oidc/authentik/login/callback/"]
}

module "oauth2-mealie" {
  source                       = "./oauth2_application"
  name                         = "Mealie"
  icon_url                     = "https://raw.githubusercontent.com/walkxcode/dashboard-icons/main/svg/mealie.svg"
  launch_url                   = "https://mealie.exelent.click"
  description                  = "Cooking receipts"
  newtab                       = true
  group                        = "Selfhosted"
  auth_groups                  = [authentik_group.users.id]
  authorization_flow           = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow            = data.authentik_flow.default-provider-invalidation-flow.id
  client_id                    = module.secret_mealie.fields["OIDC_CLIENT_ID"]
  client_secret                = module.secret_mealie.fields["OIDC_CLIENT_SECRET"]
  include_default_email_scope  = false
  additional_property_mappings = formatlist(authentik_property_mapping_provider_scope.mealie.id)
  redirect_uris                = ["https://mealie.exelent.click/login"]
}

module "oauth2-arcane" {
  source             = "./oauth2_application"
  name               = "Arcane"
  icon_url           = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/arcane.svg"
  launch_url         = "https://arcane.exelent.click"
  description        = "Container management UI"
  newtab             = true
  group              = "Infrastructure"
  auth_groups        = [authentik_group.infrastructure.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_arcane.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_arcane.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://arcane.exelent.click/auth/oidc/callback"]
}

module "oauth2-lubelogger" {
  source             = "./oauth2_application"
  name               = "Lubelogger"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/lubelogger.png"
  launch_url         = "https://lubelogger.exelent.click"
  description        = "Vehicle management"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_lubelogger.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_lubelogger.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://lubelogger.exelent.click/Login/RemoteAuth"]
}

module "oauth2-immich" {
  source             = "./oauth2_application"
  name               = "Immich"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/immich.png"
  launch_url         = "https://photos.exelent.click"
  description        = "Self-hosted google photos"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_immich.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_immich.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://photos.exelent.click/auth/login", "app.immich:///oauth-callback", "https://photos.exelent.click/user-settings"]
}

module "oauth2-komga" {
  source             = "./oauth2_application"
  name               = "Komga"
  icon_url           = "https://raw.githubusercontent.com/walkxcode/dashboard-icons/main/svg/komga.svg"
  launch_url         = "https://komga.exelent.click"
  description        = "Comics, mangas, BDs, magazines and eBooks"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_komga.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_komga.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://komga.exelent.click/login/oauth2/code/authentik"]
}

module "oauth2-securo" {
  source             = "./oauth2_application"
  name               = "Securo"
  icon_url           = "https://raw.githubusercontent.com/securo-finance/securo/main/favicons/android-icon-192x192.png"
  launch_url         = "https://securo.exelent.click"
  description        = "Personal finance"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_securo.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_securo.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://securo.exelent.click/api/auth/oidc/callback"]
}

module "oauth2-litellm" {
  source             = "./oauth2_application"
  name               = "LiteLLM"
  icon_url           = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/litellm.svg"
  launch_url         = "https://litellm.exelent.click"
  description        = "LLM gateway"
  newtab             = true
  group              = "Infrastructure"
  auth_groups        = [authentik_group.infrastructure.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_litellm.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_litellm.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://litellm.exelent.click/sso/callback"]
}

module "oauth2-karakeep" {
  source             = "./oauth2_application"
  name               = "Karakeep"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/karakeep.svg"
  launch_url         = "https://karakeep.exelent.click"
  description        = "Bookmark everything"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_karakeep.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_karakeep.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://karakeep.exelent.click/api/auth/callback/custom"]
}

module "oauth2-hermes" {
  source             = "./oauth2_application"
  name               = "Hermes"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/hermes.png"
  launch_url         = "https://hermes.exelent.click"
  description        = "AI agent"
  newtab             = true
  group              = "Infrastructure"
  auth_groups        = [authentik_group.infrastructure.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_type        = "public"
  client_id          = module.secret_hermes.fields["OIDC_CLIENT_ID"]
  redirect_uris      = ["https://hermes.exelent.click/auth/callback"]
}

module "oauth2-homebox" {
  source             = "./oauth2_application"
  name               = "Homebox"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/homebox.svg"
  launch_url         = "https://homebox.exelent.click"
  description        = "Household inventory"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_homebox.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_homebox.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://homebox.exelent.click/api/v1/users/login/oidc/callback"]
}

module "oauth2-frappe" {
  source             = "./oauth2_application"
  name               = "Frappe LMS"
  icon_url           = "https://cdn.jsdelivr.net/gh/selfhst/icons/png/frappe-lending.png"
  launch_url         = "https://frappe.exelent.click"
  description        = "Learning management"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_frappe.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_frappe.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://frappe.exelent.click/api/method/frappe.integrations.oauth2_logins.custom/authentik"]
}

module "oauth2-dawarich" {
  source             = "./oauth2_application"
  name               = "Dawarich"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/dawarich.svg"
  launch_url         = "https://dawarich.exelent.click"
  description        = "Location history"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_dawarich.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_dawarich.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://dawarich.exelent.click/users/auth/openid_connect/callback"]
}

module "oauth2-vikunja" {
  source             = "./oauth2_application"
  name               = "Vikunja"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/vikunja.svg"
  launch_url         = "https://vikunja.exelent.click"
  description        = "Task management"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_vikunja.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_vikunja.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://vikunja.exelent.click/auth/openid/authentik"]
}

module "oauth2-kitchenowl" {
  source             = "./oauth2_application"
  name               = "KitchenOwl"
  icon_url           = "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/kitchenowl.svg"
  launch_url         = "https://kitchenowl.exelent.click"
  description        = "Groceries and meal planning"
  newtab             = true
  group              = "Selfhosted"
  auth_groups        = [authentik_group.users.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_kitchenowl.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_kitchenowl.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://kitchenowl.exelent.click/signin/redirect", "kitchenowl:/signin/redirect"]
}

module "oauth2-mcp-gateway" {
  source             = "./oauth2_application"
  name               = "MCP Gateway"
  icon_url           = "https://cdn.jsdelivr.net/gh/selfhst/icons/svg/model-context-protocol.svg"
  launch_url         = "https://mcp.exelent.click"
  description        = "Self-hosted MCP gateway"
  newtab             = true
  group              = "Infrastructure"
  auth_groups        = [authentik_group.infrastructure.id]
  authorization_flow = resource.authentik_flow.provider-authorization-implicit-consent.uuid
  invalidation_flow  = data.authentik_flow.default-provider-invalidation-flow.id
  client_id          = module.secret_mcp_gateway.fields["OIDC_CLIENT_ID"]
  client_secret      = module.secret_mcp_gateway.fields["OIDC_CLIENT_SECRET"]
  redirect_uris      = ["https://mcp.exelent.click/oauth/callback"]
}
