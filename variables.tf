variable "aws_region" {
  type    = string
  default = "eu-north-1"
}

variable "my_ip" {
  description = "Your public IP in CIDR format"
  type        = string
}