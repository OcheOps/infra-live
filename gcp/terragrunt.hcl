remote_state {
  backend = "gcs"
  config = {
    bucket = "your-iac-state"
    prefix = "${path_relative_to_include()}"
  }
}

generate "providers" {
  path      = "providers.tf"
  if_exists = "overwrite"
  contents  = <<EOF
provider "google" {
  project = "your-gcp-project-id"
  region  = "europe-west1"
}
EOF
}
