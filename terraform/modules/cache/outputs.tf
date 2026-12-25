output "cache_endpoint" {
  description = "Primary endpoint hostname for the Valkey cluster. TLS-required; clients connect via redis://[auth]@<endpoint>:port."
  value       = aws_elasticache_replication_group.cache.primary_endpoint_address
}

output "cache_port" {
  description = "Cache port (6379)."
  value       = aws_elasticache_replication_group.cache.port
}

output "cache_cluster_id" {
  description = "Replication group identifier."
  value       = aws_elasticache_replication_group.cache.id
}

output "cache_secret_id" {
  description = "Name of the Secrets Manager secret that holds the Valkey AUTH token. The boot script reads it."
  value       = "moodle/cache/auth"
}
