# TMS — Requirements Management System

Hệ thống quản lý yêu cầu cho dự án **TMS** sử dụng GitHub Issues, Projects và Actions.

## Ánh xạ tháp yêu cầu
- **NEED** → Label `type:need` (`NEED-01` → `NEED-03`)
- **FEAT** → Label `type:feat` (`FEAT-01` → `FEAT-08`)
- **UC** → Label `type:uc` (10 UC trọng tâm)
- **SUPL** → Label `type:supl` (5 SUPL phân loại theo `FURPS+`)

## Tự động hóa
- `.github/workflows/ai-classify-issue.yml`: Gán nhãn `needs-analysis`, bình luận hướng dẫn và gọi LLM API phân loại issue mới (khi có secret `ANTHROPIC_API_KEY`).
- `.github/workflows/weekly-po-report.yml`: Tạo báo cáo tiến độ và cảnh báo GAP hàng tuần cho PO.
