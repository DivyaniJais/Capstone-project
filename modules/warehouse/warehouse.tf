terraform {
required_providers {
snowflake = {
source = "snowflakedb/snowflake"
}
}
}

resource "snowflake_warehouse" "wh" {
name = upper(var.name)
warehouse_size = var.warehouse_size
auto_suspend= var.auto_suspend
auto_resume = true
initially_suspended = true
}