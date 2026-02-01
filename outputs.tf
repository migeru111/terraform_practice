# =============================================================================
# 出力定義 (Outputs)
# =============================================================================
# terraform apply 後に表示される値を定義します。
# 他のTerraformモジュールから参照することもできます。

# -----------------------------------------------------------------------------
# 基本的な出力
# -----------------------------------------------------------------------------

output "pet_name" {
  description = "生成されたペット名"
  value       = random_pet.example.id
}

output "unique_id" {
  description = "生成されたユニークID"
  value       = random_id.example.hex
}

output "priority" {
  description = "生成された優先度"
  value       = random_integer.priority.result
}

# -----------------------------------------------------------------------------
# センシティブな出力
# -----------------------------------------------------------------------------

output "generated_password" {
  description = "生成されたパスワード（機密情報）"
  value       = random_password.database.result
  sensitive   = true  # terraform output では隠される
}

# -----------------------------------------------------------------------------
# ファイルパスの出力
# -----------------------------------------------------------------------------

output "config_file_path" {
  description = "生成された設定ファイルのパス"
  value       = local_file.config.filename
}

output "readme_file_path" {
  description = "生成されたREADMEファイルのパス"
  value       = local_file.readme.filename
}

# -----------------------------------------------------------------------------
# ローカル変数の出力
# -----------------------------------------------------------------------------

output "full_name" {
  description = "完全なリソース名"
  value       = local.full_name
}

output "common_tags" {
  description = "共通タグ"
  value       = local.common_tags
}

# -----------------------------------------------------------------------------
# 複合的な出力
# -----------------------------------------------------------------------------

output "summary" {
  description = "設定のサマリー"
  value = {
    app_name    = var.app_name
    environment = var.environment
    pet_name    = random_pet.example.id
    unique_id   = random_id.example.hex
    full_name   = local.full_name
  }
}

# -----------------------------------------------------------------------------
# 条件付き出力
# -----------------------------------------------------------------------------

output "production_config_created" {
  description = "本番用設定ファイルが作成されたかどうか"
  value       = length(local_file.production_config) > 0 ? "Yes" : "No"
}

# -----------------------------------------------------------------------------
# データソースからの出力
# -----------------------------------------------------------------------------

output "main_tf_size" {
  description = "main.tfファイルのサイズ（バイト）"
  value       = length(data.local_file.example.content)
}
