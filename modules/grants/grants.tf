terraform {
required_providers {
snowflake = {
source = "snowflakedb/snowflake"
}
}
}
# Grant usage on database
resource "snowflake_grant_privileges_to_account_role" "db_usage" {
  #provider          = snowflake.useradmin
  privileges        = ["USAGE"]
  account_role_name = var.role_name

  on_account_object {
    object_type = "DATABASE"
    object_name = var.database_name
  }
}

# Grant usage on schema
resource "snowflake_grant_privileges_to_account_role" "schema_usage" {
  #provider          = snowflake.useradmin
  privileges        = ["USAGE"]
  account_role_name = var.role_name

  on_schema {
    schema_name = var.schema_name
  }
}

# Grant select on all existing tables
resource "snowflake_grant_privileges_to_account_role" "all_tables" {
  #provider          = snowflake.useradmin
  privileges        = ["SELECT"]
  account_role_name = var.role_name

  on_schema_object {
    all {
      object_type_plural = "TABLES"
      in_schema          = var.schema_name
    }
  }
}

# Grant select on future tables
resource "snowflake_grant_privileges_to_account_role" "future_tables" {
  #provider          = snowflake.useradmin
  privileges        = ["SELECT"]
  account_role_name = var.role_name

  on_schema_object {
    future {
      object_type_plural = "TABLES"
      in_schema          = var.schema_name
    }
  }
}