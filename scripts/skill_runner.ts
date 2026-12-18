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
