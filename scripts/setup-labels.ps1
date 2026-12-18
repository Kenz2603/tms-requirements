$labels = @(
  @{n="type:need"; c="5319E7"; d="Business Need"},
  @{n="type:feat"; c="1D76DB"; d="Product Feature"},
  @{n="type:uc"; c="0E8A16"; d="Use Case"},
  @{n="type:supl"; c="D93F0B"; d="Supplementary Requirement"},
  @{n="need:01"; c="C5DEF5"; d="Lien ket NEED-01"},
  @{n="need:02"; c="BFDADC"; d="Lien ket NEED-02"},
  @{n="need:03"; c="D4C5F9"; d="Lien ket NEED-03"},
  @{n="moscow:must"; c="B60205"; d="Bat buoc co"},
  @{n="moscow:should"; c="E99695"; d="Nen co"},
  @{n="moscow:could"; c="FBCA04"; d="Co the co"},
  @{n="moscow:wont"; c="CCCCCC"; d="Chua lam dot nay"},
  @{n="status:draft"; c="EDEDED"; d="Nhap ban dau"},
  @{n="status:analysis"; c="FEF2C0"; d="Dang phan tich"},
  @{n="status:specified"; c="C2E0C6"; d="Da dac ta xong"},
  @{n="status:in-dev"; c="0052CC"; d="Dang phat trien"},
  @{n="status:testing"; c="5319E7"; d="Dang kiem thu"},
  @{n="status:done"; c="0E8A16"; d="Hoan thanh"},
  @{n="furps:F"; c="1D76DB"; d="Functionality"},
  @{n="furps:U"; c="0E8A16"; d="Usability"},
  @{n="furps:R"; c="D93F0B"; d="Reliability"},
  @{n="furps:P"; c="B60205"; d="Performance"},
  @{n="furps:S"; c="5319E7"; d="Supportability"},
  @{n="needs-analysis"; c="FBCA04"; d="Issue moi can BA phan tich"},
  @{n="report"; c="006B75"; d="Bao cao tien do tu dong"}
)
foreach ($l in $labels) {
  gh label create $l.n --color $l.c --description $l.d --force
}
Write-Host "Da tao/cap nhat xong $($labels.Count) labels."
