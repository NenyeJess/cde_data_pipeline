terraform {
  backend "s3" {
    bucket = "cdebite-capstone-state-file"
    key    = "staging/cdebite.tfstate"
    region = "eu-north-1"
  }
}
