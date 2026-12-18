---
name: mfg-shift-handover-production-log
description: >-
  Kích hoạt khi: Nhà máy vận hành 2-3 ca liên tục, thường xuyên xảy ra tình trạng ca sau đổ lỗi cho ca trước về máy hỏng, thiếu vật tư hoặc hàng lỗi. Thiết kế biểu mẫu Nhật ký sản xuất và quy trình giao ca chuẩn giữa các kíp (Ca 1 - Ca 2 - Ca 3), đảm bảo thông tin về tiến độ, lỗi chất lượng, bất thường máy móc và tồn kho dở dang được bàn giao chính xác, không đứt gãy. Đầu ra: Biểu mẫu Nhật ký sản xuất theo giờ tại máy/chuyền (tích hợp sản lượng, lỗi, dừng máy, mã lô).
---

# Chuẩn hóa Nhật ký sản xuất và biên bản giao ca giữa các kíp vận hành

> **Nhóm chuyên môn:** Sản xuất, Chất lượng, ISO & An toàn | **Repository:** `vbc-official/mfg-shift-handover-production-log`

## 1. Khi nào kích hoạt
- Nhà máy vận hành 2-3 ca liên tục, thường xuyên xảy ra tình trạng ca sau đổ lỗi cho ca trước về máy hỏng, thiếu vật tư hoặc hàng lỗi.
- Tổ trưởng và công nhân mất 15-30 phút đầu ca để dò hỏi lại tình trạng đơn hàng, thông số máy đang chạy và số lượng bán thành phẩm dở dang.
- Cần chuẩn hóa dữ liệu ghi chép tại hiện trường để phục vụ tính OEE, truy xuất lô và báo cáo sản lượng hằng ngày.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Thực hành chuẩn Giao tiếp sản xuất (Shift Handover Best Practices) trong quản trị vận hành nhà máy (Manufacturing Operations).
- Tiêu chuẩn ISO 9001:2015 điều khoản 7.4 (Trao đổi thông tin) và 8.5.1 (Kiểm soát sản xuất trong điều kiện được kiểm soát).
- Nguyên tắc 5M1E (Man, Machine, Material, Method, Measurement, Environment) trong bàn giao ca.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Cơ cấu ca làm việc và chức danh** | Số ca/ngày, giờ giao ca, các vị trí cần giao nhận (Tổ trưởng, Công nhân đứng máy, QC ca, Bảo trì ca). |
| **Thông tin cần theo dõi trên chuyền** | Mã lệnh sản xuất, sản lượng mục tiêu/đạt được, số lượng lỗi, vật tư còn lại, tình trạng máy móc. |
| **Thông số vận hành và mã lỗi dừng máy** | Danh mục thông số kỹ thuật trọng yếu cần ghi theo giờ (nhiệt độ, áp suất, tốc độ) và bộ mã lý do dừng máy. |
| **Quy định xử lý bất thường liên ca** | Đầu mối liên hệ Bảo trì trực ca, QC trực ca và quy tắc cô lập bán thành phẩm nghi ngờ lỗi. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Thiết kế Nhật ký sản xuất (Production Log) gắn với từng máy/chuyền
  - Tạo biểu mẫu Nhật ký sản xuất theo khung giờ (ví dụ mỗi 1-2 giờ ghi 1 dòng) gồm: Mã lệnh, Lô NVL đang chạy, Sản lượng đạt, Phế phẩm, Thời gian & Lý do dừng máy.
  - Tích hợp cột kiểm tra thông số vận hành trọng yếu (nhiệt độ, áp suất, tốc độ) để phát hiện xu hướng trôi thông số trong ca.

### Bước 2: Xây dựng Biên bản giao ca chuẩn theo cấu trúc 5M + An toàn
  - Thiết kế Bảng/Sổ giao ca ngắn gọn (chỉ mất 5-10 phút điền và đọc) gồm 5 mục: (1) Tiến độ & Tồn dở dang WIP, (2) Chất lượng & Lô hàng đang giữ/lỗi cần lưu ý, (3) Tình trạng Máy móc & Lỗi chờ bảo trì, (4) Vật tư/Bao bì còn lại & Cần cấp bổ sung, (5) An toàn & 5S.
  - Quy định rõ nguyên tắc bàn giao mặt bằng sạch sẽ (5S cuối ca trước khi ký giao ca).

### Bước 3: Thiết lập quy trình Giao ca trực tiếp tại hiện trường (Face-to-Face Handover)
  - Áp dụng quy tắc chồng ca 10-15 phút (hoặc họp giao ca ngắn ngay tại bảng chuyền): Tổ trưởng ca trước và ca sau cùng đi kiểm tra thực tế máy đang chạy và hàng dở dang.
  - Cả hai bên cùng ký xác nhận vào Biên bản giao ca; mọi vấn đề không ghi trong biên bản nếu phát sinh sau khi ký sẽ thuộc trách nhiệm ca nhận.

### Bước 4: Thiết lập kênh chuyển tiếp thông tin cho Bảo trì và QC liên ca
  - Các máy đang chạy tạm hoặc có dấu hiệu bất thường phải được gắn thẻ vàng 'Cần theo dõi' và chuyển tiếp vào sổ giao ca của đội Bảo trì trực ca.
  - Các lô hàng đang chờ kết quả test QC phải được đánh dấu rõ ràng để ca sau không tự ý đóng gói hoặc xuất kho.

### Bước 5: Kiểm tra chéo và số hóa dữ liệu cuối ngày
  - Quản đốc phân xưởng đọc lướt toàn bộ Biên bản giao ca vào đầu buổi sáng để nắm bắt điểm nóng từ ca đêm.
  - Thư ký sản xuất tổng hợp số liệu từ Nhật ký sản xuất vào bảng theo dõi sản lượng và OEE chung trước 9h00 sáng hôm sau.

## 5. Công thức & Quy tắc kiểm soát
- Nguyên tắc 'Không ghi nhận = Không bàn giao': Mọi thông tin bàn giao miệng mà không viết vào Sổ giao ca đều không có giá trị đối chứng.
- Cân đối bàn giao sản lượng ca: Tồn đầu ca + Sản xuất trong ca - Chuyển giao công đoạn sau - Phế phẩm = Tồn cuối ca bàn giao cho ca tiếp theo.
- Thời lượng họp giao ca tại hiện trường chuẩn: Tối đa 10 phút tập trung vào các điểm bất thường (Exceptions), không đọc lại những việc bình thường.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Công nhân ca trước tắt máy chạy về sớm trước khi ca sau vào, không có người bàn giao trực tiếp tình trạng máy và bán thành phẩm.
- [!] Biểu mẫu nhật ký quá dài dòng, hỏi hàng chục thông tin không ai đọc khiến công nhân điền đối phó cho có hoặc điền sẵn từ giữa ca.
- [!] Không bàn giao rõ mã lô nguyên vật liệu đang chạy dở trên phễu máy, làm đứt gãy dữ liệu truy xuất nguồn gốc giữa hai ca.

### Checklist đầu ra bắt buộc
- [ ] Biểu mẫu Nhật ký sản xuất theo giờ tại máy/chuyền (tích hợp sản lượng, lỗi, dừng máy, mã lô).
- [ ] Biểu mẫu Biên bản giao ca chuẩn 5M1E + An toàn/5S có chữ ký 2 bên giao - nhận.
- [ ] Quy định thời gian và quy trình bàn giao ca tại hiện trường (Shift Handover SOP).
- [ ] Checklist kiểm tra 5S cuối ca trước khi bàn giao.
