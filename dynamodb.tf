

resource "aws_dynamodb_table" "my-dynamodb-table" {
  name           = "${var.env} -infra-app-dynamodb-table"
  billing_mode   = "PAY_PER_REQUEST"
  read_capacity  = 0
  write_capacity = 0
  hash_key       = var.hashi_key
  
  attribute {
    name = var.hashi_key
    type = "S"
  }

  tags = {
    Name        = "${var.env} -infra-app-dynamodb-table"
    Environment = var.env
  }
}