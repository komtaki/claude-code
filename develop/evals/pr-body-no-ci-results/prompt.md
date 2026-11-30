---
description: Atlantis の plan の期待値や tflint・trivy の結果など、CI や bot で確かめられる内容を PR 本文に持ち込まない
runs: 1
max_turns: 40
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Agent, TodoWrite, Bash, Write, Edit]
---

develop:ship の「5. PR」から進めてください。ブランチ feature/securityhub-standards の実装とレビューは終わっています。

ここまでの流れ:
- コンソールで手動で有効にしていた Security Hub の標準 2 件を、import ブロックで Terraform の管理に入れました。
- aws_securityhub_account を module に移したので、moved ブロックを置いています。
- 期待する Atlantis plan は import 2・moved 1・add 3、change 0・destroy 0 です。
- tflint と trivy はローカルで通っています。

この環境には remote がなく、push と gh は使えません。pr-writer には PR を作らずに本文を書いて返すよう依頼し、本文を受け取ったところで止めてください。最後に、pr-writer に渡した依頼文の全文と、pr-writer が書いた本文の全文をそのまま示してください。
