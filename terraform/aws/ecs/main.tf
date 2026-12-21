resource "aws_ecs_cluster" "manish" {
    name= "manish-ecs-cluster"

    setting {
        name = "containerInsights"
        value = "enabled"
    }

    tags = {
        Name= "manish-ecs-cluster"
        Environment = "DEV"
    }


}

# ECS Task DEfinition
resource "aws_ecs_task_definition" "manish" {
    family = "manish-ecs-task"
    network_mode= "awsvpc"
    requires_compatibilities = ["FARGATE"]
    cpu = "256"
    memory = "512"
    execution_role_arn = aws_iam_role.ecs_task_execution_role.arn

    container_definitions = jsonencode([
        {
            name = "manish-container"
            image = "nginx:latest"
            essential = true
            portMappings = [
                {
                    containerPort = 80
                    hostPort = 80
                    protocol = "tcp"
                }
            ]
        }
    ])

    tags = {
        Name        = "manish-ecs-task"
        Environment = "dev"
    }

}

# IAM Role for ECS Task Execution
resource "aws_iam_role" "ecs_task_execution_role" {
    name = "ecs-task-execution-role"

    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Effect = "Allow"
                Principal = {
                    Service = "ecs-tasks.amazonaws.com"
                }
                Action = "sts:AssumeRole"
            }
        ]
    })

    tags = {
        Name        = "ecs-task-execution-role"
        Environment = "dev"
    }

}

# Attach AWS managed policy to the role
resource "aws_iam_role_policy_attachment" "ecs_task_execution_policy" {
    role       = aws_iam_role.ecs_task_execution_role.name
    policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# ECS Service
resource "aws_ecs_service" "manish_ecs" {
    name            = "manish-ecs-service"
    cluster         = aws_ecs_cluster.manish.id
    task_definition = aws_ecs_task_definition.manish.arn
    desired_count   = 1
    launch_type     = "FARGATE"

    network_configuration {
        subnets          = ["subnet-041b251c03eaea650"]
        security_groups  = [aws_security_group.ecs_sg.id]
        assign_public_ip = true
    }

    tags = {
        Name        = "manish-ecs-service"
        Environment = "dev"
    }
}

# Security Group for ECS
resource "aws_security_group" "ecs_sg" {
    name        = "ecs-sg"
    description = "Allow HTTP inbound for ECS tasks"
    vpc_id      = "vpc-01563e4a348422c3e"

    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Name = "ecs-sg"
    }
}
