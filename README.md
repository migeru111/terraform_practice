# Terraform 基本サンプル

Terraformの基本的な使い方を学ぶためのサンプルプロジェクトです。
クラウドアカウントなしでローカル環境で実行できます。

## ファイル構成

```
.
├── main.tf           # メインの設定ファイル（リソース定義）
├── variables.tf      # 変数定義
├── outputs.tf        # 出力定義
├── terraform.tfvars  # 変数の値
└── README.md         # このファイル
```

## 前提条件

- Terraform >= 1.0.0 がインストールされていること

### Terraformのインストール

```bash
# macOS (Homebrew)
brew install terraform

# Ubuntu/Debian
sudo apt-get update && sudo apt-get install -y gnupg software-properties-common
wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform

# バージョン確認
terraform version
```

## 基本的なコマンド

### 1. 初期化 (terraform init)

プロバイダーのダウンロードとワークスペースの初期化を行います。
**最初に必ず実行してください。**

```bash
terraform init
```

### 2. フォーマット (terraform fmt)

コードを標準的なスタイルに整形します。

```bash
terraform fmt
```

### 3. 検証 (terraform validate)

設定ファイルの構文チェックを行います。

```bash
terraform validate
```

### 4. 計画 (terraform plan)

実行される変更内容を事前に確認します。**実際には何も変更されません。**

```bash
terraform plan
```

### 5. 適用 (terraform apply)

実際にリソースを作成/変更します。

```bash
terraform apply

# 確認をスキップする場合（自動化向け）
terraform apply -auto-approve
```

### 6. 出力確認 (terraform output)

定義された出力値を表示します。

```bash
terraform output

# 特定の出力を表示
terraform output pet_name

# センシティブな値を表示
terraform output -raw generated_password
```

### 7. 状態確認 (terraform show)

現在の状態を表示します。

```bash
terraform show
```

### 8. 破棄 (terraform destroy)

作成したリソースをすべて削除します。

```bash
terraform destroy

# 確認をスキップする場合
terraform destroy -auto-approve
```

## 学習ポイント

### 変数の種類 (variables.tf)

| 型 | 説明 | 例 |
|---|---|---|
| `string` | 文字列 | `"hello"` |
| `number` | 数値 | `42` |
| `bool` | 真偽値 | `true` / `false` |
| `list(T)` | 同じ型の要素のリスト | `["a", "b", "c"]` |
| `map(T)` | キーと値のマップ | `{ key = "value" }` |
| `object({...})` | 構造化されたオブジェクト | `{ name = "test", count = 1 }` |

### 変数の設定方法（優先順位順）

1. コマンドライン: `-var="app_name=myapp"`
2. 変数ファイル: `-var-file="custom.tfvars"`
3. 環境変数: `TF_VAR_app_name=myapp`
4. `terraform.tfvars` ファイル（自動読み込み）
5. `*.auto.tfvars` ファイル（自動読み込み）
6. デフォルト値

### 便利な組み込み関数

```hcl
# 文字列操作
upper("hello")           # "HELLO"
lower("HELLO")           # "hello"
format("Hello, %s!", "World")  # "Hello, World!"

# リスト操作
length(["a", "b", "c"])  # 3
element(["a", "b", "c"], 1)  # "b"
concat(["a"], ["b", "c"])    # ["a", "b", "c"]

# マップ操作
merge({a = 1}, {b = 2})  # {a = 1, b = 2}
lookup({a = 1}, "a", 0)  # 1

# ファイル操作
file("./path/to/file")   # ファイル内容を読み込み
templatefile("./template.tpl", { name = "value" })

# 条件分岐
var.enabled ? "yes" : "no"

# JSON
jsonencode({ key = "value" })
jsondecode("{\"key\": \"value\"}")
```

## 次のステップ

1. **AWS プロバイダー**: EC2、S3、RDS などの AWS リソースを管理
2. **モジュール**: 再利用可能なコンポーネントを作成
3. **バックエンド**: 状態ファイルを S3 などに保存
4. **ワークスペース**: 複数の環境を管理

## 参考リンク

- [Terraform 公式ドキュメント](https://developer.hashicorp.com/terraform/docs)
- [Terraform Registry](https://registry.terraform.io/) - プロバイダーとモジュールの検索
- [HashiCorp Learn](https://developer.hashicorp.com/terraform/tutorials) - チュートリアル
