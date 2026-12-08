output "jupyter_notebook_endpoint" {
  description = "Jupyter Notebook endpoint"
  value = aws_sagemaker_notebook_instance.jupyter.url
}

output "notebook_instance_name" {
  value = aws_sagemaker_notebook_instance.jupyter.name
}
