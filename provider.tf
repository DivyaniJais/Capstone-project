terraform {
  required_providers {
    snowflake = {
      source = "snowflakedb/snowflake"
    }
  }
}

/*locals {
  organization_name = "aekfcsx"
  account_name      = "pg93210"
  private_key_path  = "C:/Users/DivyaniPardeshi/rsa_key.p8"
}*/

provider "snowflake" {
  
  organization_name      = "aekfcsx"
  account_name           = "pg93210"
  user                   = "DIVYA"
  role                   = "ACCOUNTADMIN"
  authenticator          = "SNOWFLAKE_JWT"
  private_key            = file("C:/Users/DivyaniPardeshi/rsa_key.p8")
  private_key_passphrase = "Like5@Paratha"
}


