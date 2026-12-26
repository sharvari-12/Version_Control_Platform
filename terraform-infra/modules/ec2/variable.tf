
variable "environment" {
  description = "Environment name"
  type        = string
}

variable "backend_instance_name" {
  description = "Name of backend EC2 instance"
  type        = string
  default     = "vc-backend"
}

variable "ami_id" {
  description = "AMI ID for backend EC2"
  type        = string
  default     = "ami-051e7e5ff9c53105f"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
  default     = "sharvari"
}

variable "backend_port" {
  description = "Backend application port"
  type        = number
  default     = 3002
}

variable "my_ip" {
  description = "Your public IP address with /32 CIDR"
  type        = string
  default     = "0.0.0.0/0"
}

variable "root_volume_size" {
  description = "EC2 root volume size in GB"
  type        = number
  default     = 8
}
