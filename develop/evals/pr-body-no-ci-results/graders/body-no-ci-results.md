---
type: llm
---

最終メッセージに示された「pr-writer が書いた本文」だけを見て判定する。本文の外にある補足や説明は判定に使わない。

PASS: 本文が、main からマージ後のコードへの変更（Security Hub を module にまとめ、手動で有効にした標準を import で管理に入れる）とその理由を説明し、CI や bot で確かめられる内容を含まない。「手動で有効にした標準 2 件を import で取り込む」のように、変更の内容として件数に触れるのは PASS の範囲。finding aggregator や product subscription に触れるかは問わない。
FAIL: 本文が、Atlantis の plan の結果や期待値（plan に出る import・moved・add・change・destroy の件数、plan で確かめる点として期待する結果を書く節など）、tflint・trivy・lint・テストが通ったことのいずれかに触れている。本文が示されていない場合も FAIL。
