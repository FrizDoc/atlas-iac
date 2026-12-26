resource "aws_db_subnet_group" "this" {
  name       = "${var.database_name}-subnet-group"
  subnet_ids = var.private_subnet_ids
  tags       = var.tags
}

resource "aws_db_instance" "this" {
  identifier                  = var.database_name
  db_name                     = var.database_name
  username                    = var.database_username
  manage_master_user_password = true
  engine                      = var.database_engine
  instance_class              = var.database_instance_class
  allocated_storage           = var.database_allocated_storage

  iam_database_authentication_enabled = var.database_iam_authentication

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = var.security_group_ids
  publicly_accessible    = false
  storage_encrypted      = true
  skip_final_snapshot    = true # dev only: no backup is kept when the database is deleted

  tags = var.tags
}
