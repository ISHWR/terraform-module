resource "aws_dynamodb_table" "ib-dynamo" {
  name         = "${var.my_environment}-${var.dynamo_table_name}"
  billing_mode = "PAY_PER_REQUEST" # or "PROVISIONED"
  hash_key     = "UserId"          # Primary key

  attribute {
    name = "UserId"
    type = "S" # S = String, N = Number, B = Binary
  }

}
 
