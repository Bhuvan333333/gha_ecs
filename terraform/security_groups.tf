data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "alb_sg" {

  name = "alb-sg"

  description = "Allow internet traffic to ALB"

  vpc_id = data.aws_vpc.default.id

  ingress {

    from_port = 80

    to_port = 80

    protocol = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }
}

resource "aws_security_group" "ecs_sg" {

  name = "ecs-sg"

  description = "Allow traffic from ALB"

  vpc_id = data.aws_vpc.default.id

  ingress {

    from_port = 5000

    to_port = 5000

    protocol = "tcp"

    security_groups = [
      aws_security_group.alb_sg.id
    ]
  }

  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }
}