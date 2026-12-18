#!/usr/bin/env python3
"""Python runner and input validator for ads-youtube-action-demand-gen."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "134",
  "slug": "ads-youtube-action-demand-gen",
  "title": "Triển khai YouTube Video Action và chiến dịch Demand Gen",
  "description": "Thiết kế chiến dịch YouTube Ads (Video Action / Demand Gen) chuyển đổi cao với cấu trúc video ABCD (Attract, Brand, Connect, Direct), kết hợp In-feed, Shorts và Discover để mở rộng tệp khách hàng mới.",
  "category": "Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Mục tiêu & Trang đích",
      "detail": "Thu Lead, mua hàng Website hay kéo nhận diện có đo lường chuyển đổi; URL Landing Page tương ứng."
    },
    {
      "field": "Tài sản Video & Hình ảnh",
      "detail": "Video ngang 16:9 (cho In-Stream), video dọc 9:16 (cho YouTube Shorts), ảnh vuông/ngang (cho Discover/In-Feed)."
    },
    {
      "field": "Dữ liệu tệp đối tượng (First-Party)",
      "detail": "Tệp khách đã mua, khách truy cập web, danh sách từ khóa Search thắng để tạo Custom Segment."
    },
    {
      "field": "Ngân sách & Kỳ vọng CPA/ROAS",
      "detail": "Ngân sách thử nghiệm tối thiểu và mức CPA mục tiêu cho kênh tạo nhu cầu (thường cao hơn Search Brand)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra kịch bản Video theo chuẩn ABCD (5 giây vàng)",
      "actions": [
        "Attract (0-5s): Mở đầu bằng khung hình chuyển động nhanh, câu hỏi/tình huống gây chú ý trước khi nút 'Skip Ad' xuất hiện ở giây thứ 5.",
        "Brand & Connect: Đưa thương hiệu/sản phẩm xuất hiện tự nhiên trong 5 giây đầu và giữ nhịp kể chuyện giải quyết vấn đề; Direct: đặt CTA rõ ràng ở 5 giây cuối kèm thẻ hiển thị URL."
      ]
    },
    {
      "stepTitle": "Thiết lập chiến dịch Demand Gen đa định dạng",
      "actions": [
        "Chọn mục tiêu Sales hoặc Website Traffic / Leads với chiến lược giá thầu Maximize Conversions (hoặc Target CPA khi đã đủ dữ liệu).",
        "Tách Ad Group theo nhóm đối tượng rõ ràng: (1) Custom Segments (những người từng tìm từ khóa High-Intent trên Google Search), (2) Lookalike Segment (2.5%-5% từ tệp khách mua), (3) Retargeting."
      ]
    },
    {
      "stepTitle": "Phân bổ định dạng hiển thị (YouTube Shorts, In-Stream, Discover)",
      "actions": [
        "Nạp đủ cả Video 16:9 và 9:16 (Shorts) + Bộ ảnh carousel/single image để Demand Gen phân phối tự nhiên trên từng bề mặt.",
        "Nếu muốn kiểm soát riêng kênh YouTube Shorts hoặc In-Stream, sử dụng cài đặt kênh hiển thị (Channel Controls) trong Demand Gen."
      ]
    },
    {
      "stepTitle": "Loại trừ vị trí hiển thị rác (Kids Channels & Mobile Apps)",
      "actions": [
        "Loại trừ các kênh nội dung trẻ em (Made for Kids) và danh mục game/trẻ em để tránh trẻ nhỏ bấm nhầm làm tụt tỷ lệ chuyển đổi.",
        "Tắt hiển thị trên màn hình TV (Connected TV) nếu mục tiêu là thu click trực tiếp về Landing Page điền form."
      ]
    },
    {
      "stepTitle": "Đánh giá hiệu quả qua Click + Engaged-View Conversion",
      "actions": [
        "Theo dõi cả View Rate (>= 25%-30%), CTR (>= 0.5%-0.8% với In-Stream; >= 1.5% với Discover), Engaged-View Conversions và Search Lift (lượng tìm kiếm thương hiệu tăng lên).",
        "Kiểm tra hiệu ứng hỗ trợ chéo trên GA4 (Assisted Conversions) thay vì chỉ đánh giá theo Last-Click."
      ]
    }
  ],
  "rules": [
    "Video View Rate chuẩn YouTube In-Stream = Views / Impressions (Mục tiêu >= 25%-30%).",
    "Ngân sách ngày khuyến nghị cho Demand Gen: >= 10x-15x CPA mục tiêu hoặc tối thiểu $20-$50/ngày/chiến dịch để thuật toán học ổn định.",
    "Cấu trúc 5 giây đầu Video YouTube: Hook hình ảnh + Vấn đề/Lợi ích + Tên thương hiệu trước khi người dùng kịp bấm Skip."
  ],
  "pitfalls": [
    "Dùng nguyên video TVC chậm rãi 5 giây đầu toàn logo mờ ảo để chạy YouTube In-Stream, khiến 90% người xem bấm Skip ngay.",
    "Không loại trừ kênh hoạt hình/thiếu nhi, dẫn đến tỷ lệ click cao từ phụ huynh đưa điện thoại cho con xem nhưng không có đơn hàng.",
    "Đánh giá YouTube/Demand Gen hoàn toàn bằng Last-Click trong 3 ngày đầu rồi vội vã tắt chiến dịch."
  ],
  "checklist": [
    "Checklist đánh giá và chỉnh sửa kịch bản Video theo khung ABCD (nhấn mạnh 5 giây đầu).",
    "Cấu trúc chiến dịch Demand Gen kèm phân nhóm Audience Signals (Custom Search Intent + Lookalike).",
    "Danh sách loại trừ Placement (Kids channels, TV screens nếu chạy conversion web).",
    "Khung báo cáo hiệu quả đa chiều (View Rate, CTR, Click Conversion, Engaged-View, Brand Search Lift)."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
