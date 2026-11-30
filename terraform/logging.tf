resource "aws_cloudwatch_log_group" "calculator" {

  name = "/ecs/calculator"

  retention_in_days = 7
}