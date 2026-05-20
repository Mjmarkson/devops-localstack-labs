provider "aws" {
    region = "us-west-1"
    access_key = "test-access-key"
    secret_key = "test-secret-key"

      endpoints {
    s3 = "http://localhost:4566"
  }

  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  s3_use_path_style           = true
  
}