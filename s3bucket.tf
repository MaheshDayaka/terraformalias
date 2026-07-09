resource "aws_s3-bucket" "mynewbucket" {
bucket = "maheshbucket1998"
}
resource "aws_s3_bucket_versioning" "versioning" {
bucket = aws_s3_bucket.mynewbucket.id
versioning_configuration {
status = "Enabled"
}
}
