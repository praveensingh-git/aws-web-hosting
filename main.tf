terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.14.1"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

resource "random_string" "string" {
  length  = 7
  numeric = true
  upper   = false
  special = false
}

resource "aws_s3_bucket" "s3_bucket_02" {
  bucket = "s3-bucket-number-${random_string.string.result}"
}


resource "aws_s3_bucket_website_configuration" "example" {
  bucket = aws_s3_bucket.s3_bucket_02.id

  index_document {
    suffix = "index.html"
  }
}


resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.s3_bucket_02.id
  key          = "index.html"
  source       = "./index.html"
  content_type = "text/html"
}
resource "aws_s3_object" "css" {
  bucket       = aws_s3_bucket.s3_bucket_02.id
  key          = "style.css"
  source       = "./style.css"
  content_type = "text/css"
}


resource "aws_s3_bucket_policy" "mywebapp" {
  bucket = aws_s3_bucket.s3_bucket_02.id
  policy = jsonencode(
    {
      Version = "2012-10-17",
      Statement = [
        {
          Sid       = "PublicReadGetObject",
          Effect    = "Allow",
          Principal = "*",
          Action    = "s3:GetObject",
          Resource  = "arn:aws:s3:::${aws_s3_bucket.s3_bucket_02.id}/*"
        }
      ]
    }
  )
}

resource "aws_s3_bucket_public_access_block" "example" {
  bucket                  = aws_s3_bucket.s3_bucket_02.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

output "name" {
  value = aws_s3_bucket_website_configuration.example.website_endpoint
}
