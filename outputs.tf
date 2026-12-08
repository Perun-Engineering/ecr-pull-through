output "secret_arns" {
  description = "Map of registry name to the ARN of its Secrets Manager credentials secret. Registries without credentials are absent."
  value       = { for name, secret in module.secrets_manager_credentials : name => secret.secret_arn }
}

output "pull_through_cache_urls" {
  description = "List of ECR pull-through cache URLs for your images"
  value = {
    for name, _ in var.registries :
    name => "${local.account_id}.dkr.ecr.${local.region}.amazonaws.com/${name}/your_image:tag"
  }
}
