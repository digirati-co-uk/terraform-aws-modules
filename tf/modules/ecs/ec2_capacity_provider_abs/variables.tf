variable "name" {
  type = string
}

variable "min_instances" {
  type    = number
  default = 0
}

variable "max_instances" {
  type    = number
  default = 1
}

variable "instance_requirements" {
  description = "The attribute requirements for the type of instances to be considered"
  type        = any
  default     = {}
}

variable "mixed_instances_policy" {
  description = "Configuration block containing settings to define launch targets for Auto Scaling groups"
  type        = any
  default     = {}
}

variable "cluster_name" {
  type = string
}

variable "security_group_ids" {
  type = list(string)
}

variable "subnets" {
  type = list(string)
}

variable "assign_public_ips" {
  type    = bool
  default = false
}

variable "ami_id" {
  description = "AMI ID to use for ECS instances. Defaults to the latest ECS-optimised Amazon Linux 2023 (x86_64) via SSM Parameter Store lookup"
  type        = string
  default     = ""
}

variable "root_size_gb" {
  description = "Size of root volume (/dev/xvda) volume used by os + docker"
  type        = number
  default     = 25
}

variable "root_volume_type" {
  description = "Type of root volume (/dev/xvda) volume used by os + docker"
  type        = string
  default     = "gp2"
}

variable "data_size_gb" {
  description = "Size of additional data volume, mounted as /dev/xvdf"
  type        = number
  default     = 0
}

variable "data_volume_type" {
  description = "Size of additional data volume, mounted as /dev/xvdf"
  type        = string
  default     = "gp2"
}

variable "scaling_action_cooldown" {
  type    = number
  default = 120
}

variable "additional_user_data" {
  description = "Additional user_data script to run when creating instances. Default will set cluster name in ecs config"
  type        = string
  default     = null
}

variable "managed_termination_protection" {
  description = "ENABLED to stop the ASG scaling in instances running non-daemon tasks. Also sets protect_from_scale_in on the ASG"
  type        = string
  default     = "DISABLED"

  validation {
    condition     = contains(["ENABLED", "DISABLED"], var.managed_termination_protection)
    error_message = "managed_termination_protection must be 'ENABLED' or 'DISABLED'"
  }
}

variable "key_name" {
  description = "EC2 key pair name to use"
}

variable "managed_draining" {
  description = "ENABLED to have ECS drain tasks from instances before the ASG terminates them (e.g. instance refresh, health check replacement, spot interruption)"
  type        = string
  default     = "DISABLED"

  validation {
    condition     = contains(["ENABLED", "DISABLED"], var.managed_draining)
    error_message = "managed_draining must be 'ENABLED' or 'DISABLED'"
  }
}

variable "suspended_processes" {
  description = "ASG processes to suspend, e.g. [\"AZRebalance\"]"
  type        = list(string)
  default     = []
}
