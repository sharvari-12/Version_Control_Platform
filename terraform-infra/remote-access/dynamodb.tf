resource "aws_dynamodb_table" "state-dynamodb-table" {
  name         = "terraform-state-dynamodb-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"


  attribute {
    name = "LockID"
    type = "S" #Datatype which is string
  }

  tags = {
    Name = "terraform-state-dynamodb-table"
  }
}
