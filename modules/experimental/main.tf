data "ibm_iam_account_settings" "iam_account_settings" {
}

data "ibm_iam_auth_token" "token_data" {
}

locals {
  traits_path = "https://${var.api_endpoint}/v1/accounts/${data.ibm_iam_account_settings.iam_account_settings.account_id}/traits"
  headers = {
    Account                = data.ibm_iam_account_settings.iam_account_settings.account_id
    Authorization          = data.ibm_iam_auth_token.token_data.iam_access_token
    Content-Type           = "application/json"
    X-HTTP-Method-Override = "PATCH"
  }
}

data "http" "fs_validated" {
  url             = local.traits_path
  method          = "POST"
  request_body    = "{\"fs_ready\": ${var.fs_validated}}"
  request_headers = local.headers
}

data "http" "user_list_visibility" {
  url             = local.traits_path
  method          = "POST"
  request_body    = "{\"team_directory_enabled\": ${var.user_list_visibility}}"
  request_headers = local.headers
}
