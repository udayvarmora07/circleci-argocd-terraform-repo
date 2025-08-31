variable "vpc_cidr_block" {
  description = "vpc cidr block"
  type = string
}

variable "project_name" {
  description = "project name"
  type = string
  default = "argocd-project"
}

variable "pub_sub1_cidr_block" {
  description = "public subnet1 cidr block"
  type = string
}

variable "pub_sub2_cidr_block" {
  description = "public subnet2 cidr block"
  type = string
}

variable "pri_sub1_cidr_block" {
  description = "private subnet1 cidr block"
  type = string
}

variable "pri_sub2_cidr_block" {
  description = "private subnet2 cidr block"
  type = string
}