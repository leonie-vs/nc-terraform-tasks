resource "aws_s3_bucket" "pair-bucket-task1" {
  bucket = "nc-pair-bucket"
}

resource "aws_s3_object" "test-file-task1" {
  bucket = aws_s3_bucket.pair-bucket-task1.id
  key = "test_file.txt"
  source = "./test_file.txt"
}
