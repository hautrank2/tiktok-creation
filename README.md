# TikTok Anime POV — Dự án Nội dung Hình ảnh Tả thực

Dự án xây dựng loạt bài đăng **TikTok Photo Mode (trượt ảnh dọc 9:16)** theo concept **First-Person POV (góc nhìn thứ nhất)** của các nhân vật Anime nổi tiếng, tái hiện theo phong cách **Điện ảnh Live-Action Hollywood (Style #2)**.

---

## 1. Chiến lược nội dung tổng thể

* **Định dạng:** Ảnh dọc **9:16**, mỗi bài đăng tập trung **1 nhân vật duy nhất** (gồm **6–8 slide** kể trọn 1 ngày hoặc hành trình tiêu biểu qua đôi mắt nhân vật).
* **Phong cách chủ đạo (đã chốt):** **Hollywood Live-Action Cinematic (#2)**
  * Ống kính điện ảnh 35mm anamorphic, màu phim ấm (golden hour / teal & orange), xóa phông tự nhiên, film grain mịn, chất liệu tả thực (gỗ tàu biển tróc sơn, vải denim, rơm đan, thức ăn bốc khói).
  * **Nhận diện qua tiền cảnh & đạo cụ** (tay, trang phục, vành mũ, đồ vật đặc trưng) — không lộ mặt nhân vật khác để giữ trọn cảm giác POV và tránh sai nét.
  * **Ảnh sạch không chèn chữ sẵn** để tự thêm text bằng font TikTok (tối ưu SEO & thuật toán đọc chữ của TikTok).

---

## 2. Lộ trình Series dự kiến

### Series 1 — One Piece
1. **Tập 1: Monkey D. Luffy (Tàu Going Merry — Pre-Timeskip)** — *Đang triển khai (4/8 slide hoàn tất)* → Xem chi tiết tại [luffy_going_merry/README.md](luffy_going_merry/README.md)
2. **Tập 2: Roronoa Zoro** *(dự kiến)* — Phòng tập/boong tập với tạ siêu nặng, giá 3 thanh katana, bình sake, ngủ gật trên boong, đấu kiếm.
3. **Tập 3: Vinsmoke Sanji** *(dự kiến)* — Căn bếp ánh đèn vàng ấm, thái hải sản, bày tiệc thịt, khói thuốc lá bên quầy bar, ổ khóa tủ lạnh chống Luffy.
4. **Tập 4: Nami** *(dự kiến)* — Bàn vẽ hải đồ, la bàn Log Pose, tiền vàng Beri, chăm sóc vườn quýt trên boong tàu.

### Series 2 — Naruto *(dự kiến)*
1. **Naruto Uzumaki** — Quầy mì Ichiraku Ramen ban đêm, băng trán làng Lá, luyện tập trong rừng, ngắm tượng Hokage hoàng hôn.
2. **Kakashi Hatake** — Đọc *Icha Icha Paradise* trên cành cây, sân tập đầy nắng, đài tưởng niệm dưới mưa.
3. **Sasuke Uchiha** — Đứng trên cột điện làng Lá hoàng hôn, chuôi kiếm Kusanagi & tia điện Chidori mờ ảo.

---

## 3. Cấu trúc thư mục dự án

```text
videos/
├── README.md                          # Tổng quan kế hoạch & lộ trình series
├── luffy_style_test/                  # Thử nghiệm 4 phong cách & bản test đầu tàu cũ
│   ├── README.md
│   ├── 1_photorealistic.jpg
│   ├── 2_cinematic.jpg
│   ├── 3_unreal3d.jpg
│   ├── 4_semi_realistic_anime.jpg
│   └── 01_going_merry_bow_old.jpg
└── luffy_going_merry/                 # Bộ ảnh chính thức Tập 1: Luffy (Pre-Timeskip)
    ├── README.md                      # Kịch bản chi tiết, gallery, prompt gốc & text TikTok
    ├── 01_going_merry_sheep_head.jpg
    ├── 02_crows_nest_going_merry.jpg
    ├── 03_merry_dining_locked_fridge.jpg
    └── 04_knock_up_stream_skypiea.jpg
```

---

## 4. Xem nhanh Tập 1: POV Luffy — Tàu Going Merry (4/8 slide đã xong)

| Slide 1: Ngồi trên đầu cừu Merry | Slide 2: Tổ Quạ nhìn xuống tàu | Slide 3: Phòng ăn & tủ lạnh khóa xích | Slide 4: Knock Up Stream lên Skypiea |
| :---: | :---: | :---: | :---: |
| ![Slide 1](luffy_going_merry/01_going_merry_sheep_head.jpg) | ![Slide 2](luffy_going_merry/02_crows_nest_going_merry.jpg) | ![Slide 3](luffy_going_merry/03_merry_dining_locked_fridge.jpg) | ![Slide 4](luffy_going_merry/04_knock_up_stream_skypiea.jpg) |

*Xem đầy đủ chi tiết, prompt của Slide 5–8 và gợi ý đăng TikTok trong [luffy_going_merry/README.md](luffy_going_merry/README.md). Xem so sánh 4 phong cách thử nghiệm tại [luffy_style_test/README.md](luffy_style_test/README.md).*
