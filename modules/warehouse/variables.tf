variable "name" {
  type = string
}

variable "warehouse_type" {
  type    = string
  default = "STANDARD"
}

variable "warehouse_size" {
  type    = string
  default = "SMALL"
}

variable "max_cluster_count" {
  type    = number
  default = 1
}

variable "min_cluster_count" {
  type    = number
  default = 1
}

variable "auto_suspend" {
  type    = number
  default = 60
}

variable "auto_resume" {
  type    = bool
  default = true
}

variable "enable_query_acceleration" {
  type    = bool
  default = false
}

variable "initially_suspended" {
  type    = bool
  default = true
}