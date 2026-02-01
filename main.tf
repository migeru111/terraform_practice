# =============================================================================
# Terraform 基本サンプル
# =============================================================================
# このファイルはTerraformの基本的な使い方を学ぶためのサンプルです。
# クラウドアカウントなしでローカル環境で実行できます。

# -----------------------------------------------------------------------------
# Terraformの設定
# -----------------------------------------------------------------------------
terraform {
  # Terraformのバージョン指定
  required_version = ">= 1.0.0"

  # 使用するプロバイダーの指定
  required_providers {
    # ローカルファイルを操作するプロバイダー
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
    # ランダムな値を生成するプロバイダー
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

# -----------------------------------------------------------------------------
# リソース定義
# -----------------------------------------------------------------------------

# ランダムなペット名を生成（ユニークな名前が必要な場合に便利）
resource "random_pet" "example" {
  length    = 2        # 2つの単語で構成
  separator = "-"      # 単語の区切り文字
  prefix    = var.prefix
}

# ランダムなID生成（一意識別子が必要な場合に便利）
resource "random_id" "example" {
  byte_length = 4
}

# ランダムな整数生成
resource "random_integer" "priority" {
  min = 1
  max = 100
}

# ランダムなパスワード生成
resource "random_password" "database" {
  length           = var.password_length
  special          = true
  override_special = "!@#$%"
}

# ローカルファイルの作成
resource "local_file" "config" {
  filename = "${path.module}/output/config.json"
  content = jsonencode({
    app_name    = var.app_name
    environment = var.environment
    pet_name    = random_pet.example.id
    unique_id   = random_id.example.hex
    priority    = random_integer.priority.result
    created_at  = timestamp()
    tags        = var.tags
  })

  # ファイルの権限設定
  file_permission = "0644"
}

# テンプレートを使ったファイル生成
resource "local_file" "readme" {
  filename = "${path.module}/output/README.txt"
  content  = <<-EOT
    ====================================
    アプリケーション設定情報
    ====================================

    アプリ名: ${var.app_name}
    環境: ${var.environment}
    ペット名: ${random_pet.example.id}
    ユニークID: ${random_id.example.hex}
    優先度: ${random_integer.priority.result}

    このファイルはTerraformによって自動生成されました。
  EOT
}

# -----------------------------------------------------------------------------
# ローカル変数（locals）
# -----------------------------------------------------------------------------
# 計算された値や、複数回使用する値を定義
locals {
  # 完全な名前を組み立て
  full_name = "${var.prefix}-${var.app_name}-${var.environment}"

  # 共通タグにリソース固有の情報を追加
  common_tags = merge(var.tags, {
    managed_by = "terraform"
    pet_name   = random_pet.example.id
  })
}

# -----------------------------------------------------------------------------
# データソース
# -----------------------------------------------------------------------------
# 既存のリソースや外部情報を参照（読み取り専用）
data "local_file" "example" {
  # このファイルが存在する場合のみ読み込む
  # 実際のプロジェクトでは、外部設定ファイルの読み込みなどに使用
  filename = "${path.module}/main.tf"
}

# -----------------------------------------------------------------------------
# 条件分岐の例
# -----------------------------------------------------------------------------
resource "local_file" "production_config" {
  # 本番環境の場合のみ作成（countを使った条件分岐）
  count = var.environment == "production" ? 1 : 0

  filename = "${path.module}/output/production.json"
  content = jsonencode({
    warning = "This is a production environment!"
    debug   = false
  })
}
