import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
