$ErrorActionPreference = "Stop"
function New-TmsIssue {
  param([string]$Title, [string]$Labels, [string]$Body)
  $url = (gh issue create --title $Title --label $Labels --body $Body | Out-String).Trim()
  if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($url)) {
    throw "Khong tao duoc issue: $Title"
  }
  $num = ($url -split '/')[-1]
  Write-Host "Da tao #$num : $Title"
  return $num
}

# 3 NEED
$n1 = New-TmsIssue "NEED-01: So hoa va giam tai quy trinh dang ky mon hoc" "type:need,need:01,moscow:must,status:specified" "Stakeholder: Phong Dao tao & Sinh vien.`nMo ta: Chuyen toan bo dang ky tin chi sang truc tuyen.`nAC: [ ] Ho tro web/mobile; [ ] Khong trung lich hoc."
$n2 = New-TmsIssue "NEED-02: Minh bach thoi khoa bieu va ket qua hoc tap" "type:need,need:02,moscow:must,status:specified" "Stakeholder: Sinh vien & Giang vien.`nMo ta: Theo doi lich hoc, lich thi, bang diem theo thoi gian thuc.`nAC: [ ] Dong bo thoi gian thuc; [ ] Loc theo hoc ky."
$n3 = New-TmsIssue "NEED-03: Nang cao hieu qua quan tri va bao cao dao tao" "type:need,need:03,moscow:should,status:analysis" "Stakeholder: Ban Giam hieu & Quan tri vien.`nMo ta: Quan ly lop hoc phan, phan quyen va xuat bao cao.`nAC: [ ] Phan quyen RBAC; [ ] Xuat Excel/PDF."

# 8 FEAT
$f1 = New-TmsIssue "FEAT-01: Dang ky lop hoc phan truc tuyen" "type:feat,need:01,moscow:must,status:specified" "Part of #$n1 (NEED-01).`nStakeholder: Sinh vien.`nAC: [ ] Kiem tra tien quyet va si so."
$f2 = New-TmsIssue "FEAT-02: Huy va dieu chinh dang ky trong dot bo sung" "type:feat,need:01,moscow:should,status:analysis" "Part of #$n1 (NEED-01).`nStakeholder: Sinh vien.`nAC: [ ] Hoan si so ngay khi huy."
$f3 = New-TmsIssue "FEAT-03: Canh bao trung lich va vuot tin chi" "type:feat,need:01,moscow:must,status:specified" "Part of #$n1 (NEED-01).`nStakeholder: Phong Dao tao.`nAC: [ ] Chan luu khi trung gio hoc."
$f4 = New-TmsIssue "FEAT-04: Tra cuu thoi khoa bieu va lich su dang ky" "type:feat,need:02,moscow:must,status:in-dev" "Part of #$n2 (NEED-02).`nStakeholder: Sinh vien.`nAC: [ ] Hien thi theo tuan va hoc ky."
$f5 = New-TmsIssue "FEAT-05: Xem bang diem va GPA" "type:feat,need:02,moscow:must,status:analysis" "Part of #$n2 (NEED-02).`nStakeholder: Sinh vien & Co van.`nAC: [ ] Tinh dung diem he 4 va he 10."
$f6 = New-TmsIssue "FEAT-06: Thong bao thay doi lich hoc" "type:feat,need:02,moscow:could,status:draft" "Part of #$n2 (NEED-02).`nStakeholder: Sinh vien & Giang vien.`nAC: [ ] Gui thong bao trong 5 phut."
$f7 = New-TmsIssue "FEAT-07: Quan ly lop hoc phan va phan quyen" "type:feat,need:03,moscow:must,status:specified" "Part of #$n3 (NEED-03).`nStakeholder: Admin & Phong Dao tao.`nAC: [ ] Tao/sua/dong lop hoc phan."
$f8 = New-TmsIssue "FEAT-08: Bao cao thong ke dang ky hoc phan" "type:feat,need:03,moscow:should,status:draft" "Part of #$n3 (NEED-03).`nStakeholder: Lanh dao khoa.`nAC: [ ] Xuat bao cao theo khoa va mon."

# 10 UC
$u1  = New-TmsIssue "UC-DK-01: Sinh vien dang ky mon hoc" "type:uc,need:01,moscow:must,status:in-dev" "Part of #$f1 (FEAT-01) | NEED-01 (#$n1)`nAC: - [ ] Given con cho va khong trung lich When xac nhan Then luu dang ky va giam si so."
$u2  = New-TmsIssue "UC-DK-02: Sinh vien tim kiem lop hoc phan theo mon" "type:uc,need:01,moscow:must,status:testing" "Part of #$f1 (FEAT-01) | NEED-01 (#$n1)`nAC: - [ ] Given nhap ma mon When tim kiem Then tra ve danh sach lop, lich, giang vien va si so."
$u3  = New-TmsIssue "UC-DK-03: Sinh vien huy mon da dang ky" "type:uc,need:01,moscow:should,status:specified" "Part of #$f2 (FEAT-02) | NEED-01 (#$n1)`nAC: - [ ] Given dang trong dot huy When xac nhan Then xoa mon va cong lai si so."
$u4  = New-TmsIssue "UC-DK-04: He thong kiem tra trung lich va gioi han tin chi" "type:uc,need:01,moscow:must,status:specified" "Part of #$f3 (FEAT-03) | NEED-01 (#$n1)`nAC: - [ ] Given vuot qua 24 tin chi When chon them mon Then chan thao tac va hien ly do."
$u5  = New-TmsIssue "UC-DK-05: Sinh vien xem lich su dang ky" "type:uc,need:02,moscow:must,status:in-dev" "Part of #$f4 (FEAT-04) | NEED-02 (#$n2)`nAC: - [ ] Given chon hoc ky When tai trang Then hien thi day du mon, thoi gian va trang thai."
$u6  = New-TmsIssue "UC-LH-01: Sinh vien xem thoi khoa bieu theo tuan" "type:uc,need:02,moscow:must,status:analysis" "Part of #$f4 (FEAT-04) | NEED-02 (#$n2)`nAC: - [ ] Given da dang ky mon When chon tuan Then hien thi lich phong hoc dung khung gio."
$u7  = New-TmsIssue "UC-DT-01: Sinh vien xem bang diem tich luy" "type:uc,need:02,moscow:should,status:analysis" "Part of #$f5 (FEAT-05) | NEED-02 (#$n2)`nAC: - [ ] Given da chot diem When mo bang diem Then hien thi diem chu, he 4 va GPA."
$u8  = New-TmsIssue "UC-DT-02: He thong gui thong bao doi phong hoc" "type:uc,need:02,moscow:could,status:draft" "Part of #$f6 (FEAT-06) | NEED-02 (#$n2)`nAC: - [ ] Given admin cap nhat phong hoc When luu Then sinh vien lop do nhan thong bao."
$u9  = New-TmsIssue "UC-QT-01: Quan tri vien mo dot va cau hinh lop hoc phan" "type:uc,need:03,moscow:must,status:specified" "Part of #$f7 (FEAT-07) | NEED-03 (#$n3)`nAC: - [ ] Given thong tin hop le When tao dot dang ky Then sinh vien truy cap dung khung gio."
$u10 = New-TmsIssue "UC-QT-02: Lanh dao xuat bao cao si so cac lop" "type:uc,need:03,moscow:should,status:draft" "Part of #$f8 (FEAT-08) | NEED-03 (#$n3)`nAC: - [ ] Given chon hoc ky When xuat CSV/PDF Then hien dung si so toi da va da dang ky."

# 5 SUPL
New-TmsIssue "SUPL-01: Thoi gian phan hoi dang ky duoi 2 giay" "type:supl,furps:P,need:01,moscow:must,status:specified" "Relates to #$u1 (UC-DK-01) and #$f1 (FEAT-01).`nFURPS+: Performance.`nAC: P95 duoi 2s voi 1000 user dong thoi." | Out-Null
New-TmsIssue "SUPL-02: Dam bao giao dich khong vuot si so (ACID)" "type:supl,furps:R,need:01,moscow:must,status:specified" "Relates to #$u1 (UC-DK-01) and #$f1 (FEAT-01).`nFURPS+: Reliability.`nAC: 0 truong hop vuot si so khi test dong thoi." | Out-Null
New-TmsIssue "SUPL-03: Giao dien TKB tuong thich man hinh dien thoai" "type:supl,furps:U,need:02,moscow:should,status:analysis" "Relates to #$u6 (UC-LH-01) and #$f4 (FEAT-04).`nFURPS+: Usability.`nAC: Khong tran ngang tren viewport 375px." | Out-Null
New-TmsIssue "SUPL-04: Ghi audit log khi admin mo/dong lop hoc phan" "type:supl,furps:S,need:03,moscow:must,status:draft" "Relates to #$u9 (UC-QT-01) and #$f7 (FEAT-07).`nFURPS+: Supportability.`nAC: Luu user_id, timestamp, thay doi truoc/sau toi thieu 1 nam." | Out-Null
New-TmsIssue "SUPL-05: Ma hoa va phan quyen truy cap bang diem" "type:supl,furps:F,need:02,moscow:must,status:specified" "Relates to #$u7 (UC-DT-01) and #$f5 (FEAT-05).`nFURPS+: Functionality (Security).`nAC: Sinh vien chi doc duoc bang diem cua chinh minh (403 neu doi ID)." | Out-Null
