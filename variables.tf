# =============================================================================
# 変数定義 (Variables)
# =============================================================================
# 変数を使うことで、設定を柔軟に変更できます。
# 値は terraform.tfvars ファイルや、コマンドライン引数で指定できます。

# -----------------------------------------------------------------------------
# 基本的な変数
# -----------------------------------------------------------------------------

variable "app_name" {
  description = "アプリケーションの名前"
  type        = string
  default     = "my-app"
}

variable "environment" {
  description = "環境名（development, staging, production）"
  type        = string
  default     = "development"

  # バリデーション: 許可された値のみ受け付ける
  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "environment は development, staging, production のいずれかである必要があります。"
  }
}

variable "prefix" {
  description = "リソース名のプレフィックス"
  type        = string
  default     = "demo"
}

# -----------------------------------------------------------------------------
# 数値型の変数
# -----------------------------------------------------------------------------

variable "password_length" {
  description = "生成するパスワードの長さ"
  type        = number
  default     = 16

  # バリデーション: 8文字以上を要求
  validation {
    condition     = var.password_length >= 8
    error_message = "パスワードの長さは8文字以上である必要があります。"
  }
}

# -----------------------------------------------------------------------------
# 真偽値型の変数
# -----------------------------------------------------------------------------

variable "enable_debug" {
  description = "デバッグモードを有効にするか"
  type        = bool
  default     = false
}

# -----------------------------------------------------------------------------
# リスト型の変数
# -----------------------------------------------------------------------------

variable "allowed_users" {
  description = "許可されたユーザーのリスト"
  type        = list(string)
  default     = ["admin", "developer"]
}

variable "ports" {
  description = "開放するポートのリスト"
  type        = list(number)
  default     = [80, 443, 8080]
}

# -----------------------------------------------------------------------------
# マップ型の変数
# -----------------------------------------------------------------------------

variable "tags" {
  description = "リソースに付与するタグ"
  type        = map(string)
  default = {
    project = "terraform-learning"
    owner   = "student"
  }
}

# -----------------------------------------------------------------------------
# オブジェクト型の変数（構造化されたデータ）
# -----------------------------------------------------------------------------

variable "database_config" {
  description = "データベースの設定"
  type = object({
    engine         = string
    version        = string
    instance_class = string
    storage_gb     = number
    multi_az       = bool
  })
  default = {
    engine         = "mysql"
    version        = "8.0"
    instance_class = "db.t3.micro"
    storage_gb     = 20
    multi_az       = false
  }
}

# -----------------------------------------------------------------------------
# センシティブな変数
# -----------------------------------------------------------------------------

variable "api_key" {
  description = "APIキー（機密情報）"
  type        = string
  default     = "dummy-api-key-for-demo"
  sensitive   = true  # terraform planの出力で値が隠される
}

# -----------------------------------------------------------------------------
# Nullableな変数
# -----------------------------------------------------------------------------

variable "optional_feature" {
  description = "オプションの機能設定（nullの場合は無効）"
  type        = string
  default     = null
  nullable    = true
}
