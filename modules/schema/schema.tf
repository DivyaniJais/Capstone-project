terraform {
required_providers {
snowflake = {
source = "snowflakedb/snowflake"
}
}
}

resource "snowflake_schema" "tf_db_tf_schema" {
  name                = var.schname
  #database            = snowflake_database.tf_db.name
  database             = var.dbname
  with_managed_access = false
}