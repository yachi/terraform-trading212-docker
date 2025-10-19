variable "host" {
  description = "Docker host to connect to"
  type        = string
  default     = "10.0.10.55"
}

variable "external_port" {
  description = "External port to expose"
  type        = number
  default     = 8080
}
