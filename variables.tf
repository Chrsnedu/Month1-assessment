variable "region" {
  description = "AWS region to use"
  type        = string
  default     = "us-east-1"
}

variable "profile" {
  description = "AWS profile to use"
  sensitive   = true
  type        = string
}

variable "shared_credentials_files" {
  description = "AWS shared credentials file to use"
  sensitive   = true
  type        = list(string)
}

variable "availability_zone" {
  description = "Availability zone to use"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidr" {
  description = "CIDR block for private subnet"
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}
variable "bastion_instance_type" {
  description = "Instance type for bastion host"
  type        = string
  default     = "t3.micro"
}

variable "web_instance_type" {
  description = "Instance type for web servers"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_type" {
  description = "Instance type for database server"
  type        = string
  default     = "t3.small"
}

variable "public_key_path" {
  description = "Path to the public SSH key file"
  type        = string
  sensitive   = true
}

variable "my_ip" {
  description = "Your IP address for bastion access (CIDR format, e.g., 192.168.1.0/32)"
  type        = string
  sensitive   = true
}

variable "web_user_pass" {
  description = "Password for the web server SSH user"
  type        = string
  sensitive   = true
}
variable "db_user_pass" {
  description = "Password for the database server SSH user"
  type        = string
  sensitive   = true
}
