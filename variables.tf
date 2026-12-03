variable "region-name" {
  default = "us-west-2"
}

variable "ami-id" {
  default = "ami-01efcd02dec460269"
}

variable "instance-type" {
  default = "t3.micro"
}

variable "key-name" {
  default = "terraform-key"
}

variable "server-name" {
  default = "terraform-server"
}

variable "user-name" {
  default = "terraform-user"
}

variable "bucket-name" {
  default = "terraform-bucket0123456"
}

variable "vpc-cidr" {
  default = "10.0.0.0/16"
}

variable "vpc-name" {
  default = "terraform-vpc"
}

variable "public-subnet-cidr" {
  default = "10.0.1.0/24"
}

variable "private-subnet-cidr" {
  default = "10.0.2.0/24"
}

variable "public-subnet-name" {
  default = "terraform-public-subnet"
}

variable "private-subnet-name" {
  default = "terraform-private-subnet"
}

variable "terraform-rtb" {
  default = "terraform-public-rtb"
}

variable "terraform-sg" {
  default = "terraform-sg"
}