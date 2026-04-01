terraform {
required_providers {
snowflake = {
source = "snowflakedb/snowflake"
}
}
}


resource "snowflake_account_role" "tf_role" {

    name              = var.rolename
    comment           = "My Terraform role"
}

