#!/usr/bin/env python3
"""Python runner and input validator for mfg-shift-handover-production-log."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "294",
  "slug": "mfg-shift-handover-production-log",
  "title": "Chuẩn hóa Nhật ký sản xuất và biên bản giao ca giữa các kíp vận hành",
  "description": "Thiết kế biểu mẫu Nhật ký sản xuất và quy trình giao ca chuẩn giữa các kíp (Ca 1 - Ca 2 - Ca 3), đảm bảo thông tin về tiến độ, lỗi chất lượng, bất thường máy móc và tồn kho dở dang được bàn giao chính xác, không đứt gãy.",
  "category": "Sản xuất, Chất lượng, ISO & An toàn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Cơ cấu ca làm việc và chức danh",
      "detail": "Số ca/ngày, giờ giao ca, các vị trí cần giao nhận (Tổ trưởng, Công nhân đứng máy, QC ca, Bảo trì ca)."
    },
    {
      "field": "Thông tin cần theo dõi trên chuyền",
      "detail": "Mã lệnh sản xuất, sản lượng mục tiêu/đạt được, số lượng lỗi, vật tư còn lại, tình trạng máy móc."
    },
    {
      "field": "Thông số vận hành và mã lỗi dừng máy",
      "detail": "Danh mục thông số kỹ thuật trọng yếu cần ghi theo giờ (nhiệt độ, áp suất, tốc độ) và bộ mã lý do dừng máy."
    },
    {
      "field": "Quy định xử lý bất thường liên ca",
      "detail": "Đầu mối liên hệ Bảo trì trực ca, QC trực ca và quy tắc cô lập bán thành phẩm nghi ngờ lỗi."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thiết kế Nhật ký sản xuất (Production Log) gắn với từng máy/chuyền",
      "actions": [
        "Tạo biểu mẫu Nhật ký sản xuất theo khung giờ (ví dụ mỗi 1-2 giờ ghi 1 dòng) gồm: Mã lệnh, Lô NVL đang chạy, Sản lượng đạt, Phế phẩm, Thời gian & Lý do dừng máy.",
        "Tích hợp cột kiểm tra thông số vận hành trọng yếu (nhiệt độ, áp suất, tốc độ) để phát hiện xu hướng trôi thông số trong ca."
      ]
    },
    {
      "stepTitle": "Xây dựng Biên bản giao ca chuẩn theo cấu trúc 5M + An toàn",
      "actions": [
        "Thiết kế Bảng/Sổ giao ca ngắn gọn (chỉ mất 5-10 phút điền và đọc) gồm 5 mục: (1) Tiến độ & Tồn dở dang WIP, (2) Chất lượng & Lô hàng đang giữ/lỗi cần lưu ý, (3) Tình trạng Máy móc & Lỗi chờ bảo trì, (4) Vật tư/Bao bì còn lại & Cần cấp bổ sung, (5) An toàn & 5S.",
        "Quy định rõ nguyên tắc bàn giao mặt bằng sạch sẽ (5S cuối ca trước khi ký giao ca)."
      ]
    },
    {
      "stepTitle": "Thiết lập quy trình Giao ca trực tiếp tại hiện trường (Face-to-Face Handover)",
      "actions": [
        "Áp dụng quy tắc chồng ca 10-15 phút (hoặc họp giao ca ngắn ngay tại bảng chuyền): Tổ trưởng ca trước và ca sau cùng đi kiểm tra thực tế máy đang chạy và hàng dở dang.",
        "Cả hai bên cùng ký xác nhận vào Biên bản giao ca; mọi vấn đề không ghi trong biên bản nếu phát sinh sau khi ký sẽ thuộc trách nhiệm ca nhận."
      ]
    },
    {
      "stepTitle": "Thiết lập kênh chuyển tiếp thông tin cho Bảo trì và QC liên ca",
      "actions": [
        "Các máy đang chạy tạm hoặc có dấu hiệu bất thường phải được gắn thẻ vàng 'Cần theo dõi' và chuyển tiếp vào sổ giao ca của đội Bảo trì trực ca.",
        "Các lô hàng đang chờ kết quả test QC phải được đánh dấu rõ ràng để ca sau không tự ý đóng gói hoặc xuất kho."
      ]
    },
    {
      "stepTitle": "Kiểm tra chéo và số hóa dữ liệu cuối ngày",
      "actions": [
        "Quản đốc phân xưởng đọc lướt toàn bộ Biên bản giao ca vào đầu buổi sáng để nắm bắt điểm nóng từ ca đêm.",
        "Thư ký sản xuất tổng hợp số liệu từ Nhật ký sản xuất vào bảng theo dõi sản lượng và OEE chung trước 9h00 sáng hôm sau."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 'Không ghi nhận = Không bàn giao': Mọi thông tin bàn giao miệng mà không viết vào Sổ giao ca đều không có giá trị đối chứng.",
    "Cân đối bàn giao sản lượng ca: Tồn đầu ca + Sản xuất trong ca - Chuyển giao công đoạn sau - Phế phẩm = Tồn cuối ca bàn giao cho ca tiếp theo.",
    "Thời lượng họp giao ca tại hiện trường chuẩn: Tối đa 10 phút tập trung vào các điểm bất thường (Exceptions), không đọc lại những việc bình thường."
  ],
  "pitfalls": [
    "Công nhân ca trước tắt máy chạy về sớm trước khi ca sau vào, không có người bàn giao trực tiếp tình trạng máy và bán thành phẩm.",
    "Biểu mẫu nhật ký quá dài dòng, hỏi hàng chục thông tin không ai đọc khiến công nhân điền đối phó cho có hoặc điền sẵn từ giữa ca.",
    "Không bàn giao rõ mã lô nguyên vật liệu đang chạy dở trên phễu máy, làm đứt gãy dữ liệu truy xuất nguồn gốc giữa hai ca."
  ],
  "checklist": [
    "Biểu mẫu Nhật ký sản xuất theo giờ tại máy/chuyền (tích hợp sản lượng, lỗi, dừng máy, mã lô).",
    "Biểu mẫu Biên bản giao ca chuẩn 5M1E + An toàn/5S có chữ ký 2 bên giao - nhận.",
    "Quy định thời gian và quy trình bàn giao ca tại hiện trường (Shift Handover SOP).",
    "Checklist kiểm tra 5S cuối ca trước khi bàn giao."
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
