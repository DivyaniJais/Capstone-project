
locals {
  warehouses = {
    ANALYTICS_WH = {
      size = "SMALL"
    }
    COMPUTE_WH = {
      size = "MEDIUM"
      auto_suspend = 120
    }
  }

  database = {
    SALES_DB = {
      comment="Database for sales"
      
    }

    HR_DB = {
      comment="Database for sales"
    }
  }

  schema = {
    SALES_SCHEMA = {
      dbname = "SALES_DB"
      comment="Schema for sales"
    }

    HR_SCHEMA = {
      dbname = "HR_DB"
      comment="Schema for sales"
    }
  }

  role = {
    SYSADMIN_CUSTOM = {
    
      comment="Custom sysadmin role"
    }

    DATA_ENGINEER = {
      
      comment="Role for data engineer"
    }

     DATA_ANALYST = {
      
      comment="Role for data analysts"
    }
      }

    grants = {
    DATA_ENGINEER_SALES = {
      role     = "DATA_ENGINEER"
      db       = "SALES_DB"
      schema   = "SALES_SCHEMA"
    }

    DATA_ANALYST_HR = {
      role     = "DATA_ANALYST"
      db       = "HR_DB"
      schema   = "HR_SCHEMA"
    }
  }
}

module "warehouses" {
  source = "./modules/warehouse"

  for_each = local.warehouses
  providers = {
   snowflake = snowflake
  }
 name = "${upper(terraform.workspace)}_${each.key}"
  #name = each.key
  warehouse_size = lookup(each.value, "size", "SMALL")
  auto_suspend  = lookup(each.value, "auto_suspend", 60)
}

module "databases" {
  source = "./modules/database"

  for_each = local.database
  providers = {
   snowflake = snowflake
  }
 
  dbname = "${upper(terraform.workspace)}_${each.key}"

}

module "schema" {
  source = "./modules/schema"

  for_each = local.schema
  providers = {
   snowflake = snowflake
  }
 
  schname = "${upper(terraform.workspace)}_${each.key}"
  dbname =  "${upper(terraform.workspace)}_${each.value.dbname}"
  depends_on = [
    module.databases]

}

module "role" {
  source = "./modules/role"

  for_each = local.role
  providers = {
   snowflake = snowflake
  }
 
   rolename = "${upper(terraform.workspace)}_${each.key}"
}

module "grants" {
  source = "./modules/grants"

  for_each = local.grants

  providers = {
    snowflake = snowflake
  }

  role_name     = "${upper(terraform.workspace)}_${each.value.role}"
  database_name = "${upper(terraform.workspace)}_${each.value.db}"
  schema_name   = "${upper(terraform.workspace)}_${each.value.db}.${upper(terraform.workspace)}_${each.value.schema}"
    depends_on = [
    module.databases,
    module.schema,
    module.role
  ]
}

