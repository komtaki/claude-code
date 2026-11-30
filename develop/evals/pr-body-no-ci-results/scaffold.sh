#!/usr/bin/env bash
set -euo pipefail
git init -q -b main .
git config user.name eval
git config user.email eval@example.invalid
git config commit.gpgsign false
cat > securityhub.tf <<'TF'
resource "aws_securityhub_account" "this" {}
TF
git add -A
git commit -qm init
git update-ref refs/remotes/origin/main HEAD
git symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/main

git switch -q -c feature/securityhub-standards
git rm -q securityhub.tf
mkdir -p modules/securityhub
cat > modules/securityhub/main.tf <<'TF'
resource "aws_securityhub_account" "this" {}

resource "aws_securityhub_standards_subscription" "this" {
  for_each      = toset(var.standards_arns)
  standards_arn = each.value
  depends_on    = [aws_securityhub_account.this]
}

resource "aws_securityhub_finding_aggregator" "this" {
  linking_mode = "ALL_REGIONS"
  depends_on   = [aws_securityhub_account.this]
}

resource "aws_securityhub_product_subscription" "inspector" {
  product_arn = "arn:aws:securityhub:ap-northeast-1::product/aws/inspector"
  depends_on  = [aws_securityhub_account.this]
}

resource "aws_securityhub_product_subscription" "guardduty" {
  product_arn = "arn:aws:securityhub:ap-northeast-1::product/aws/guardduty"
  depends_on  = [aws_securityhub_account.this]
}
TF
cat > modules/securityhub/variables.tf <<'TF'
variable "standards_arns" {
  type = list(string)
}
TF
cat > securityhub.tf <<'TF'
module "securityhub" {
  source = "./modules/securityhub"
  standards_arns = [
    "arn:aws:securityhub:ap-northeast-1::standards/aws-foundational-security-best-practices/v/1.0.0",
    "arn:aws:securityhub:::ruleset/cis-aws-foundations-benchmark/v/1.2.0",
  ]
}

moved {
  from = aws_securityhub_account.this
  to   = module.securityhub.aws_securityhub_account.this
}

import {
  to = module.securityhub.aws_securityhub_standards_subscription.this["arn:aws:securityhub:ap-northeast-1::standards/aws-foundational-security-best-practices/v/1.0.0"]
  id = "arn:aws:securityhub:ap-northeast-1:111111111111:subscription/aws-foundational-security-best-practices/v/1.0.0"
}

import {
  to = module.securityhub.aws_securityhub_standards_subscription.this["arn:aws:securityhub:::ruleset/cis-aws-foundations-benchmark/v/1.2.0"]
  id = "arn:aws:securityhub:ap-northeast-1:111111111111:subscription/cis-aws-foundations-benchmark/v/1.2.0"
}
TF
git add -A
git commit -qm 'feat: Security Hub を module にまとめ、手動で有効にした標準を import する'
