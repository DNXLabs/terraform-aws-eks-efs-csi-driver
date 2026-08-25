terraform {
  required_version = ">= 1.1"

  required_providers {
    aws        = ">= 3.13"
    helm       = ">= 1.0"
    kubernetes = ">= 2.0"
    kubectl = {
      source  = "gavinbunney/kubectl"
      version = ">= 1.9.4"
    }
  }
}
