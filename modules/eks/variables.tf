variable "project_name" {
    description = "project name"
    type = string
}

variable "eks_cluster_role_arn" {
  description = "eks cluster role arn"
  type = string
}

variable "pub_sub1_id" {
  description = "vpc public subnet1 id"
  type = string
}

variable "pub_sub2_id" {
  description = "vpc public subnet2 id"
  type = string
}

variable "pri_sub1_id" {
  description = "vpc private subnet1 id"
  type = string
}

variable "pri_sub2_id" {
  description = "vpc private subnet2 id"
  type = string
}

variable "eks_node_group_role_arn" {
  description = "eks node group role arn"
  type = string
}