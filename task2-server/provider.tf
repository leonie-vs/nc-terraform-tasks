provider "aws" {
    region = "eu-west-2"
default_tags {
   tags = {
      Environment = "Development"
      Name        = "practice-server"
}
}
}
