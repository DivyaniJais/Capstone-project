terraform {
required_providers {
snowflake = {
source = "snowflakedb/snowflake"
}
}
}



resource "snowflake_database" "sales_db" {
 name         = var.dbname
  is_transient = false
}

