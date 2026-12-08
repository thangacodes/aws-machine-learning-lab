output "jupyter_notebook_endpoint" {
  description = "Jupyter Notebook endpoint"
  value = aws_sagemaker_notebook_instance.jupyter.url
}
output "notebook_instance_name" {
  value = aws_sagemaker_notebook_instance.jupyter.name
}
output "notebook_outbound_public_ip" {
  description = "Public IP used for outbound internet traffic"
  value       = data.external.public_ip.result.public_ip
}
