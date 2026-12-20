resource "aws_s3_bucket" "manish" {
    bucket = "manish-s3-bucket-148768122968"

    tags = {
        Name = "MyappBucket"
        Environment = "Dev"
    }
}

# Bucket Access Policy

resource "aws_s3_bucket_public_access_block" "manish" {
    bucket = aws_s3_bucket.manish.id
    block_public_acls = true
    block_public_policy = true
    ignore_public_acls = true
    restrict_public_buckets = true
}

resource "aws_s3_object" "beach" {
    bucket = aws_s3_bucket.manish.id
    key = "beach.png"
    source = "/Users/manish/Desktop/beach.png"
    etag   = filemd5("/Users/manish/Desktop/beach.png") 
    content_type = "image/png"
    }