resource "aws_s3_bucket" "lab" {
  bucket_prefix = "breakfix-lab-"
}

resource "aws_s3_bucket_public_access_block" "lab" {
  bucket = aws_s3_bucket.lab.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_object" "config" {
  bucket = aws_s3_bucket.lab.id
  key    = "config/app.json"

  content = jsonencode({
    application = "breakfix-lab"
    environment = "development"
    status      = "active"
  })

  content_type = "application/json"
}