#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="294"
SKILL_SLUG="mfg-shift-handover-production-log"
REPO_URL="https://github.com/vbc-official/mfg-shift-handover-production-log.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Cơ cấu ca làm việc và chức danh" "Số ca/ngày, giờ giao ca, các vị trí cần giao nhận (Tổ trưởng, Công nhân đứng máy, QC ca, Bảo trì ca)."
  printf '  - %s: %s\n' "Thông tin cần theo dõi trên chuyền" "Mã lệnh sản xuất, sản lượng mục tiêu/đạt được, số lượng lỗi, vật tư còn lại, tình trạng máy móc."
  printf '  - %s: %s\n' "Thông số vận hành và mã lỗi dừng máy" "Danh mục thông số kỹ thuật trọng yếu cần ghi theo giờ (nhiệt độ, áp suất, tốc độ) và bộ mã lý do dừng máy."
  printf '  - %s: %s\n' "Quy định xử lý bất thường liên ca" "Đầu mối liên hệ Bảo trì trực ca, QC trực ca và quy tắc cô lập bán thành phẩm nghi ngờ lỗi."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Biểu mẫu Nhật ký sản xuất theo giờ tại máy/chuyền (tích hợp sản lượng, lỗi, dừng máy, mã lô)."
  printf '%s\n' "2. [ ] Biểu mẫu Biên bản giao ca chuẩn 5M1E + An toàn/5S có chữ ký 2 bên giao - nhận."
  printf '%s\n' "3. [ ] Quy định thời gian và quy trình bàn giao ca tại hiện trường (Shift Handover SOP)."
  printf '%s\n' "4. [ ] Checklist kiểm tra 5S cuối ca trước khi bàn giao."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Thiết kế Nhật ký sản xuất (Production Log) gắn với từng máy/chuyền"
  printf '   - %s\n' "Tạo biểu mẫu Nhật ký sản xuất theo khung giờ (ví dụ mỗi 1-2 giờ ghi 1 dòng) gồm: Mã lệnh, Lô NVL đang chạy, Sản lượng đạt, Phế phẩm, Thời gian & Lý do dừng máy."
  printf '   - %s\n' "Tích hợp cột kiểm tra thông số vận hành trọng yếu (nhiệt độ, áp suất, tốc độ) để phát hiện xu hướng trôi thông số trong ca."
  printf '%s\n' "2. Xây dựng Biên bản giao ca chuẩn theo cấu trúc 5M + An toàn"
  printf '   - %s\n' "Thiết kế Bảng/Sổ giao ca ngắn gọn (chỉ mất 5-10 phút điền và đọc) gồm 5 mục: (1) Tiến độ & Tồn dở dang WIP, (2) Chất lượng & Lô hàng đang giữ/lỗi cần lưu ý, (3) Tình trạng Máy móc & Lỗi chờ bảo trì, (4) Vật tư/Bao bì còn lại & Cần cấp bổ sung, (5) An toàn & 5S."
  printf '   - %s\n' "Quy định rõ nguyên tắc bàn giao mặt bằng sạch sẽ (5S cuối ca trước khi ký giao ca)."
  printf '%s\n' "3. Thiết lập quy trình Giao ca trực tiếp tại hiện trường (Face-to-Face Handover)"
  printf '   - %s\n' "Áp dụng quy tắc chồng ca 10-15 phút (hoặc họp giao ca ngắn ngay tại bảng chuyền): Tổ trưởng ca trước và ca sau cùng đi kiểm tra thực tế máy đang chạy và hàng dở dang."
  printf '   - %s\n' "Cả hai bên cùng ký xác nhận vào Biên bản giao ca; mọi vấn đề không ghi trong biên bản nếu phát sinh sau khi ký sẽ thuộc trách nhiệm ca nhận."
  printf '%s\n' "4. Thiết lập kênh chuyển tiếp thông tin cho Bảo trì và QC liên ca"
  printf '   - %s\n' "Các máy đang chạy tạm hoặc có dấu hiệu bất thường phải được gắn thẻ vàng 'Cần theo dõi' và chuyển tiếp vào sổ giao ca của đội Bảo trì trực ca."
  printf '   - %s\n' "Các lô hàng đang chờ kết quả test QC phải được đánh dấu rõ ràng để ca sau không tự ý đóng gói hoặc xuất kho."
  printf '%s\n' "5. Kiểm tra chéo và số hóa dữ liệu cuối ngày"
  printf '   - %s\n' "Quản đốc phân xưởng đọc lướt toàn bộ Biên bản giao ca vào đầu buổi sáng để nắm bắt điểm nóng từ ca đêm."
  printf '   - %s\n' "Thư ký sản xuất tổng hợp số liệu từ Nhật ký sản xuất vào bảng theo dõi sản lượng và OEE chung trước 9h00 sáng hôm sau."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc 'Không ghi nhận = Không bàn giao': Mọi thông tin bàn giao miệng mà không viết vào Sổ giao ca đều không có giá trị đối chứng."
  printf '  * %s\n' "Cân đối bàn giao sản lượng ca: Tồn đầu ca + Sản xuất trong ca - Chuyển giao công đoạn sau - Phế phẩm = Tồn cuối ca bàn giao cho ca tiếp theo."
  printf '  * %s\n' "Thời lượng họp giao ca tại hiện trường chuẩn: Tối đa 10 phút tập trung vào các điểm bất thường (Exceptions), không đọc lại những việc bình thường."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
