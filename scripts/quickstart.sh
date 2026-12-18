#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="134"
SKILL_SLUG="ads-youtube-action-demand-gen"
REPO_URL="https://github.com/vbc-official/ads-youtube-action-demand-gen.git"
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
  printf '  - %s: %s\n' "Mục tiêu & Trang đích" "Thu Lead, mua hàng Website hay kéo nhận diện có đo lường chuyển đổi; URL Landing Page tương ứng."
  printf '  - %s: %s\n' "Tài sản Video & Hình ảnh" "Video ngang 16:9 (cho In-Stream), video dọc 9:16 (cho YouTube Shorts), ảnh vuông/ngang (cho Discover/In-Feed)."
  printf '  - %s: %s\n' "Dữ liệu tệp đối tượng (First-Party)" "Tệp khách đã mua, khách truy cập web, danh sách từ khóa Search thắng để tạo Custom Segment."
  printf '  - %s: %s\n' "Ngân sách & Kỳ vọng CPA/ROAS" "Ngân sách thử nghiệm tối thiểu và mức CPA mục tiêu cho kênh tạo nhu cầu (thường cao hơn Search Brand)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Checklist đánh giá và chỉnh sửa kịch bản Video theo khung ABCD (nhấn mạnh 5 giây đầu)."
  printf '%s\n' "2. [ ] Cấu trúc chiến dịch Demand Gen kèm phân nhóm Audience Signals (Custom Search Intent + Lookalike)."
  printf '%s\n' "3. [ ] Danh sách loại trừ Placement (Kids channels, TV screens nếu chạy conversion web)."
  printf '%s\n' "4. [ ] Khung báo cáo hiệu quả đa chiều (View Rate, CTR, Click Conversion, Engaged-View, Brand Search Lift)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra kịch bản Video theo chuẩn ABCD (5 giây vàng)"
  printf '   - %s\n' "Attract (0-5s): Mở đầu bằng khung hình chuyển động nhanh, câu hỏi/tình huống gây chú ý trước khi nút 'Skip Ad' xuất hiện ở giây thứ 5."
  printf '   - %s\n' "Brand & Connect: Đưa thương hiệu/sản phẩm xuất hiện tự nhiên trong 5 giây đầu và giữ nhịp kể chuyện giải quyết vấn đề; Direct: đặt CTA rõ ràng ở 5 giây cuối kèm thẻ hiển thị URL."
  printf '%s\n' "2. Thiết lập chiến dịch Demand Gen đa định dạng"
  printf '   - %s\n' "Chọn mục tiêu Sales hoặc Website Traffic / Leads với chiến lược giá thầu Maximize Conversions (hoặc Target CPA khi đã đủ dữ liệu)."
  printf '   - %s\n' "Tách Ad Group theo nhóm đối tượng rõ ràng: (1) Custom Segments (những người từng tìm từ khóa High-Intent trên Google Search), (2) Lookalike Segment (2.5%-5% từ tệp khách mua), (3) Retargeting."
  printf '%s\n' "3. Phân bổ định dạng hiển thị (YouTube Shorts, In-Stream, Discover)"
  printf '   - %s\n' "Nạp đủ cả Video 16:9 và 9:16 (Shorts) + Bộ ảnh carousel/single image để Demand Gen phân phối tự nhiên trên từng bề mặt."
  printf '   - %s\n' "Nếu muốn kiểm soát riêng kênh YouTube Shorts hoặc In-Stream, sử dụng cài đặt kênh hiển thị (Channel Controls) trong Demand Gen."
  printf '%s\n' "4. Loại trừ vị trí hiển thị rác (Kids Channels & Mobile Apps)"
  printf '   - %s\n' "Loại trừ các kênh nội dung trẻ em (Made for Kids) và danh mục game/trẻ em để tránh trẻ nhỏ bấm nhầm làm tụt tỷ lệ chuyển đổi."
  printf '   - %s\n' "Tắt hiển thị trên màn hình TV (Connected TV) nếu mục tiêu là thu click trực tiếp về Landing Page điền form."
  printf '%s\n' "5. Đánh giá hiệu quả qua Click + Engaged-View Conversion"
  printf '   - %s\n' "Theo dõi cả View Rate (>= 25%-30%), CTR (>= 0.5%-0.8% với In-Stream; >= 1.5% với Discover), Engaged-View Conversions và Search Lift (lượng tìm kiếm thương hiệu tăng lên)."
  printf '   - %s\n' "Kiểm tra hiệu ứng hỗ trợ chéo trên GA4 (Assisted Conversions) thay vì chỉ đánh giá theo Last-Click."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Video View Rate chuẩn YouTube In-Stream = Views / Impressions (Mục tiêu >= 25%-30%)."
  printf '  * %s\n' "Ngân sách ngày khuyến nghị cho Demand Gen: >= 10x-15x CPA mục tiêu hoặc tối thiểu $20-$50/ngày/chiến dịch để thuật toán học ổn định."
  printf '  * %s\n' "Cấu trúc 5 giây đầu Video YouTube: Hook hình ảnh + Vấn đề/Lợi ích + Tên thương hiệu trước khi người dùng kịp bấm Skip."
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
