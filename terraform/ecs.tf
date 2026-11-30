resource "aws_ecs_cluster" "calculator_cluster" {
  name = "${var.app_name}-cluster"
}

resource "aws_ecs_task_definition" "calculator" {

  family = "calculator"

  network_mode = "awsvpc"

  requires_compatibilities = ["FARGATE"]

  cpu    = "256"
  memory = "512"

  execution_role_arn = aws_iam_role.ecs_task_execution_role.arn

  container_definitions = jsonencode([
    {
      name = "calculator"

      image = "${aws_ecr_repository.calculator.repository_url}:latest"

      essential = true

      portMappings = [
        {
          containerPort = 5000
          hostPort      = 5000
        }
      ]
      logConfiguration = {
        logDriver = "awslogs"

        options = {
          awslogs-group         = aws_cloudwatch_log_group.calculator.name
          awslogs-region        = var.aws_region
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
}

resource "aws_ecs_service" "calculator" {

  name = "calculator-service"

  cluster = aws_ecs_cluster.calculator_cluster.id

  task_definition = aws_ecs_task_definition.calculator.arn

  desired_count = 1

  launch_type = "FARGATE"

  network_configuration {

    subnets = data.aws_subnets.default.ids

    security_groups = [
      aws_security_group.ecs_sg.id
    ]
    assign_public_ip = true
  }
  load_balancer {
    target_group_arn = aws_lb_target_group.calculator_tg.arn
    container_name   = "calculator"
    container_port   = 5000
  }

  depends_on = [
    aws_lb_listener.http
  ]
}