resource "aws_s3_bucket" "website" {
  bucket = "terraform-devops-static-site-12345"
}

resource "aws_s3_bucket_website_configuration" "site" {
  bucket = aws_s3_bucket.website.id

  index_document {
    suffix = "index.html"
  }
}

resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.website.id
  key    = "index.html"
  source = "./painter/index.html"
  content_type = "text/html"
}
