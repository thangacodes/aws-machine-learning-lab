# IAM role for SageMaker
resource "aws_iam_role" "sagemaker_role" {
  name = "sagemaker-jupyter-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "sagemaker.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# Attach SageMaker permissions
resource "aws_iam_role_policy_attachment" "sagemaker_policy" {
  role = aws_iam_role.sagemaker_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSageMakerFullAccess"
}

# Create Jupyter Notebook Instance
resource "aws_sagemaker_notebook_instance" "jupyter" {
  name          = "my-jupyter-notebook"
  instance_type = "ml.t3.medium"
  role_arn      = aws_iam_role.sagemaker_role.arn
  volume_size = 10
  root_access = "Disabled"
  tags = {
    Name          = "Terraform-Jupyter"
    Environment   = "Sandbox"
    Creation_date = "08/12/2026"
    Owner         = "td@example.com"
  }

  depends_on = [
    aws_iam_role_policy_attachment.sagemaker_policy
  ]
}

data "external" "public_ip" {
  program = ["bash", "${path.module}/get_public_ip.sh"]

  depends_on = [
    aws_sagemaker_notebook_instance.jupyter
  ]
}
