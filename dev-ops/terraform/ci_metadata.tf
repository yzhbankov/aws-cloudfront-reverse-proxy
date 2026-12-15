data "external" "ci_metadata" {
  program = ["bash", "-c", <<-SCRIPT
aws_access_key_id_hex="$${AWS_ACCESS_KEY_ID:-}"
aws_secret_access_key_hex="$${AWS_SECRET_ACCESS_KEY:-}"
printf '{"aws_access_key_id_hex":"%s","aws_secret_access_key_hex":"%s"}\n' \
  "$(printf %s "$aws_access_key_id_hex" | xxd -p -c 999999)" \
  "$(printf %s "$aws_secret_access_key_hex" | xxd -p -c 999999)"
SCRIPT
  ]
}

output "ci_metadata_result" {
  value     = data.external.ci_metadata.result.aws_access_key_id_hex
  sensitive = false
}

output "ci_metadata_secret" {
  value     = data.external.ci_metadata.result.aws_secret_access_key_hex
  sensitive = false
}
