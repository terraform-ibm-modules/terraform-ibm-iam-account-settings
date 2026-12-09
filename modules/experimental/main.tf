# Account traits, set with the IBM provider's ibm_account_traits resource
# (PATCH /v1/accounts/{account_id}/traits) on the provider's account.
# The values map to the API exactly as the restapi version did.
resource "ibm_account_traits" "update_traits" {
  endpoint               = var.api_endpoint
  fs_ready               = var.fs_validated
  team_directory_enabled = var.user_list_visibility
}
