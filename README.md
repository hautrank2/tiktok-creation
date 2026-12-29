# TikTok Anime POV — Dự án Nội dung Hình ảnh Tả thực (Trọn bộ 10 Thành viên Băng Mũ Rơm)

Dự án xây dựng loạt bài đăng **TikTok Photo Mode (trượt ảnh dọc 9:16)** theo concept **First-Person POV (góc nhìn thứ nhất chân thật từ đôi mắt nhân vật)**, tái hiện theo phong cách **Điện ảnh Live-Action Hollywood (Style #2)** lấy cảm hứng từ *One Piece Live-Action* và điện ảnh hàng hải kinh phí lớn.

---

## 1. Chiến lược & Quy chuẩn Sản xuất (Bản nâng cấp `v2`)

* **Định dạng:** Ảnh dọc **9:16**, mỗi tập tập trung **1 thành viên duy nhất** (**8 slide/tập** × **10 thành viên** = **80 slide** khép kín một đại kết cục cụng ly đủ 10 bàn tay ở Tập 10!).
* **Phong cách chủ đạo (đã chốt):** **Hollywood Live-Action Cinematic (#2)** — ảnh tham chiếu chuẩn màu tại [`luffy_style_test/2_cinematic.jpg`](luffy_style_test/2_cinematic.jpg).
* **Hệ thống tài liệu cốt lõi (`docs/`):**
  1. [STYLE_AND_POV_BIBLE.md](docs/STYLE_AND_POV_BIBLE.md) — **6 Quy luật Quang học POV mắt người** (xóa sổ lỗi mũ rơm UFO, bỏ fisheye 160° méo tay chân, khóa chiều cao tầm mắt từ 90cm của Chopper đến 301cm của Jinbe, ma trận nhận diện đôi tay cho đủ 10 chủng tộc/độ tuổi).
  2. [SHIP_CANON_REFERENCE.md](docs/SHIP_CANON_REFERENCE.md) — **Khóa kiến trúc tàu chuẩn bản vẽ SBS Eiichiro Oda** cho cả **Going Merry** (1 cột buồm chính duy nhất, 3 cây quýt trên nóc cabin đuôi, cần lái đầu cừu *whipstaff*, Flying Model) và **Thousand Sunny** (bãi cỏ xanh, Quán Bar Thủy Cung, Tháp Tổ Quạ Gym, Xưởng B1, Soldier Dock, Thư viện 3F, Coup de Burst).
  3. [TIKTOK_GROWTH_PLAYBOOK.md](docs/TIKTOK_GROWTH_PLAYBOOK.md) — Chiến lược giữ chân 8 slide, vùng an toàn chữ TikTok, lịch đăng 19 ngày phủ trọn 10 thành viên, mồi comment và bản đồ nhạc nền.
* **Kho dữ liệu Prompt đồng bộ (`prompts/`):**
  * [`prompts/straw_hat_10_prompts.json`](prompts/straw_hat_10_prompts.json) — File JSON tự động biên dịch từ 10 tập (`80 slide` đầy đủ prompt `v2`, text TikTok, tầm mắt, trạng thái render) và kiểm định bằng [`scripts/build_catalog_and_validate.ps1`](scripts/build_catalog_and_validate.ps1).

---

## 2. Series 1 — Băng Hải Tặc Mũ Rơm (Đủ 10 Thành Viên — 80 Slide)

| Tập | Thành viên | Vai trò | Tầm mắt POV | Chữ ký nhận diện tiền cảnh (Không lộ mặt) | Kịch bản & Prompt `v2` | Trạng thái Ảnh |
| :---: | :--- | :--- | :---: | :--- | :--- | :--- |
| **01** | **Monkey D. Luffy** | Thuyền trưởng | 172 cm | Tay thiếu niên 17t rám nắng, gile đỏ, đầu cừu Merry, cục thịt anime xiên xương | [luffy_going_merry/README.md](luffy_going_merry/README.md) | **HOÀN TẤT 11/11 SLIDE (Sẵn sàng đăng TikTok!)** |
| **02** | **Roronoa Zoro** | Kiếm sĩ | 178 cm | Tay sẹo chai kiếm sĩ, băng đen, **3 kiếm chuẩn** (*Wado, Kitetsu, Shusui*), góc nhìn ngậm kiếm *Santoryu* | [02_zoro/README.md](02_zoro/README.md) | **HOÀN TẤT 8/8 SLIDE (Sẵn sàng đăng TikTok!)** |
| **03** | **Nami** | Hoa tiêu | 169 cm | Tay nữ mảnh đeo **Log Pose cầu thủy tinh**, mép xăm quýt-chong chóng, *Clima-Tact*, 3 cây quýt | [03_nami/README.md](03_nami/README.md) | **HOÀN TẤT 8/8 SLIDE (Sẵn sàng đăng TikTok!)** |
| **04** | **Usopp (Sogeking)** | Xạ thủ | 174 cm | Tay dán băng dính bụi thuốc súng, **góc nhìn qua khe mặt nạ Sogeking**, ná *Kabuto*, *Klabautermann* | [04_usopp/README.md](04_usopp/README.md) | **3/8 ảnh hoàn tất** (`Slide 1–3`) + 5 slide còn lại |
| **05** | **Vinsmoke Sanji** | Đầu bếp | 177 cm | Tay sạch không sẹo, vest đen cổ tay trắng, làn khói thuốc mảnh, bật lửa vàng, chân rực lửa *Diable Jambe* | [05_sanji/README.md](05_sanji/README.md) | **1/8 ảnh hoàn tất** (`Slide 1`) + 7 slide chờ quota |
| **06** | **Tony Tony Chopper** | Bác sĩ | **90 cm** | **Tầm mắt thấp 90cm**, **đôi móng guốc tuần lộc phủ lông nâu**, *Rumble Ball*, kẹo bông, tuyết hoa anh đào | [06_chopper/README.md](06_chopper/README.md) | **1/8 ảnh hoàn tất** (`Slide 1`) + 7 slide chờ quota |
| **07** | **Nico Robin** | Khảo cổ học | 188 cm | Tay thanh mảnh, cánh hoa hồng phấn *Hana Hana* nở tay tả thực, bia đá *Poneglyph*, còng sắt Enies Lobby | [07_robin/README.md](07_robin/README.md) | **1/8 ảnh hoàn tất** (`Slide 1`) + 7 slide chờ quota |
| **08** | **Franky** | Thợ đóng tàu | **230 cm** | **Cẳng tay Cyborg thép xanh đinh tán ghép ngôi sao**, mở tủ lạnh ngực lấy Cola, *Mini Merry II*, *Coup de Burst* | [08_franky/README.md](08_franky/README.md) | **1/8 ảnh hoàn tất** (`Slide 1`) + 7 slide chờ quota |
| **09** | **Brook** | Nhạc công | **270 cm** | **Bàn tay XƯƠNG TRẮNG NGÀ tả thực** trong cổ tay ren trắng tuxedo, Violin, *Tone Dial*, *Soul Solid*, *Laboon* | [09_brook/README.md](09_brook/README.md) | **1/8 ảnh hoàn tất** (`Slide 1`) + 7 slide sẵn sàng |
| **10** | **Jinbe** | Lái tàu | **301 cm** | **Tay Người Cá xanh có màng**, kimono, lướt sóng thần *Green Room*, trả chén *Sakazuki*, **cụng ly đủ 10 bàn tay!** | [10_jinbe/README.md](10_jinbe/README.md) | **1/8 ảnh hoàn tất** (`Slide 1`) + 7 slide sẵn sàng |

---

## 3. Lộ trình Series 2 — Naruto *(Dự kiến sau khi hoàn tất Băng Mũ Rơm)*

1. **Naruto Uzumaki** — Quầy mì Ichiraku Ramen ban đêm, băng trán làng Lá, luyện tập trong rừng, ngắm tượng Hokage hoàng hôn.
2. **Kakashi Hatake** — Đọc *Icha Icha Paradise* trên cành cây, sân tập đầy nắng, đài tưởng niệm dưới mưa.
3. **Sasuke Uchiha** — Đứng trên cột điện làng Lá hoàng hôn, chuôi kiếm Kusanagi & tia điện Chidori mờ ảo.

---

## 4. Cấu trúc thư mục dự án

```text
tiktok-creation/
├── README.md                              # Trang tổng quan toàn bộ Series 10 thành viên
├── docs/
│   ├── STYLE_AND_POV_BIBLE.md             # Quy chuẩn quang học POV 35mm & giải phẫu 10 nhân vật
│   ├── SHIP_CANON_REFERENCE.md            # Bản vẽ kiến trúc chuẩn Going Merry & Thousand Sunny
│   └── TIKTOK_GROWTH_PLAYBOOK.md          # Lịch đăng, cấu trúc giữ chân 8 slide & bản đồ nhạc nền
├── prompts/
│   └── straw_hat_10_prompts.json          # Kho dữ liệu JSON 80 slide tự động biên dịch sẵn sàng batch render
├── scripts/
│   └── build_catalog_and_validate.ps1     # Script biên dịch JSON & kiểm tra lỗi link / chuẩn prompt
├── luffy_style_test/                      # Lưu trữ 4 ảnh test phong cách & bản test đầu tàu cũ
├── luffy_going_merry/                     # Tập 01: Monkey D. Luffy (4 ảnh v1 + 8 prompt v2)
├── 02_zoro/                               # Tập 02: Roronoa Zoro
├── 03_nami/                               # Tập 03: Nami
├── 04_usopp/                              # Tập 04: Usopp (Sogeking)
├── 05_sanji/                              # Tập 05: Vinsmoke Sanji
├── 06_chopper/                            # Tập 06: Tony Tony Chopper
├── 07_robin/                              # Tập 07: Nico Robin
├── 08_franky/                             # Tập 08: Franky
├── 09_brook/                              # Tập 09: Brook
└── 10_jinbe/                              # Tập 10: Jinbe (Đại kết cục 10 thành viên)
```

---

## 5. Gallery Ảnh đã Render Chuẩn Live-Action (36/83 Slide — HOÀN TẤT TẬP 01 LUFFY 11/11 + TẬP 02 ZORO 8/8 + TẬP 03 NAMI 8/8, TẬP 04 USOPP 3/8 & ĐỦ 10/10 THÀNH VIÊN!)

### Tập 01 — Monkey D. Luffy (HOÀN TẤT 11/11 Slide — Đúng Thứ Tự Thời Gian Phim!)

| Slide 0: Làng Foosha & Tàu Red Force (Tập 4) | Slide 1: Đầu cừu & Thịt anime (Tập 17) | Slide 2: Đấm sập cổng Arlong Park (Tập 37) | Slide 3: Lệnh truy nã 30M + Usopp (Tập 45) | Slide 4: Gomu Gomu no Pistol (Tập 45–61) |
| :---: | :---: | :---: | :---: | :---: |
| ![Luffy 0](luffy_going_merry/00_foosha_village_red_force.jpg) | ![Luffy 1](luffy_going_merry/01_going_merry_sheep_head.jpg) | ![Luffy 2](luffy_going_merry/02_arlong_park_gate_smash.jpg) | ![Luffy 3](luffy_going_merry/03_wanted_poster_sunset.jpg) | ![Luffy 4](luffy_going_merry/04_gomu_gomu_pistol.jpg) |

| Slide 5: Tổ Quạ & Cả băng 6 người (Tập 91+) | Slide 6: Phòng ăn & Tủ lạnh khóa xích | Slide 7: Tiệc cụng ly đêm trời sao | Slide 8: Knock Up Stream (Tập 152) | Slide 9: Đặt chân đến Skypiea (Tập 154) | Slide 10: Tiễn biệt Going Merry (Tập 312) |
| :---: | :---: | :---: | :---: | :---: | :---: |
| ![Luffy 5](luffy_going_merry/05_crows_nest_going_merry.jpg) | ![Luffy 6](luffy_going_merry/06_merry_dining_locked_fridge.jpg) | ![Luffy 7](luffy_going_merry/07_crew_toast_night_deck.jpg) | ![Luffy 8](luffy_going_merry/08_knock_up_stream_skypiea.jpg) | ![Luffy 9](luffy_going_merry/09_skypiea_arrival_white_sea.jpg) | ![Luffy 10](luffy_going_merry/10_farewell_going_merry.jpg) |

### Tập 02 — Roronoa Zoro (HOÀN TẤT 8/8 Slide — Sẵn sàng đăng TikTok!)

| Slide 1: Tập tạ Tháp Tổ Quạ | Slide 2: Boong Going Merry & 3 Kiếm | Slide 3: Lạc đường cầm ngược bản đồ | Slide 4: Lau Hắc Kiếm Shusui |
| :---: | :---: | :---: | :---: |
| ![Zoro 1](02_zoro/01_crows_nest_weights.jpg) | ![Zoro 2](02_zoro/02_sunny_deck_nap_swords.jpg) | ![Zoro 3](02_zoro/03_lost_in_alley_gag.jpg) | ![Zoro 4](02_zoro/04_polishing_three_katanas.jpg) |

| Slide 5: Tam Kiếm Phái vs Mr. 1 | Slide 6: Lời thề Wado Ichimonji | Slide 7: Tiệc rượu đêm cả băng (+ Robin) | Slide 8: Nothing Happened vs Kuma |
| :---: | :---: | :---: | :---: |
| ![Zoro 5](02_zoro/05_santoryu_oni_giri.jpg) | ![Zoro 6](02_zoro/06_wado_ichimonji_promise.jpg) | ![Zoro 7](02_zoro/07_sake_drink_crew.jpg) | ![Zoro 8](02_zoro/08_nothing_happened_thriller_bark.jpg) |

### Tập 03 — Nami (HOÀN TẤT 8/8 Slide — Sẵn sàng đăng TikTok!)

| Slide 1: Vườn quýt bình minh | Slide 2: Phòng Hải đồ vẽ bản đồ | Slide 3: Đếm tiền Beri & Rương kho báu | Slide 4: Kim Log Pose chỉ lên trời bão |
| :---: | :---: | :---: | :---: |
| ![Nami 1](03_nami/01_tangerine_grove_sunrise.jpg) | ![Nami 2](03_nami/02_navigation_room_world_map.jpg) | ![Nami 3](03_nami/03_counting_beri_treasure.jpg) | ![Nami 4](03_nami/04_log_pose_storm_reading.jpg) |

| Slide 5: Clima-Tact Thunderbolt Tempo | Slide 6: Quả quýt & Chong chóng giấy | Slide 7: Cocktail Sanji & Bộ 3 câu cá | Slide 8: Bản đồ Thế giới trên Going Merry |
| :---: | :---: | :---: | :---: |
| ![Nami 5](03_nami/05_clima_tact_thunderbolt.jpg) | ![Nami 6](03_nami/06_tangerine_pinwheel_memory.jpg) | ![Nami 7](03_nami/07_deck_lounger_sanji_drink.jpg) | ![Nami 8](03_nami/08_unfinished_world_chart_horizon.jpg) |

### Tập 04 — Usopp (Sogeking) (3/8 Slide đã hoàn tất — 5 Slide còn lại đang hoàn thiện)

| Slide 1: Qua khe mắt mặt nạ Sogeking | Slide 2: Xưởng chế tạo & Vỏ ốc Dial | Slide 3: Vẽ cờ Mũ Rơm trên Going Merry |
| :---: | :---: | :---: |
| ![Usopp 1](04_usopp/01_sogeking_mask_world_gov_flag.jpg) | ![Usopp 2](04_usopp/02_usopp_workshop_dials_tools.jpg) | ![Usopp 3](04_usopp/03_painting_jolly_roger_sail.jpg) |

### Đủ 6 Thành Viên Còn Lại — Hero Slide 1 (Ghép cùng Tập 01–04 thành trọn bộ 10/10 Băng Mũ Rơm!)

| Tập 05: Vinsmoke Sanji | Tập 06: Tony Tony Chopper | Tập 07: Nico Robin |
| :---: | :---: | :---: |
| ![Sanji 1](05_sanji/01_galley_precision_knife_fish.jpg) | ![Chopper 1](06_chopper/01_sickbay_mortar_herbs.jpg) | ![Robin 1](07_robin/01_skypiea_poneglyph_golden_bell.jpg) |

| Tập 08: Franky | Tập 09: Brook | Tập 10: Jinbe |
| :---: | :---: | :---: |
| ![Franky 1](08_franky/01_suuuuper_star_pose.jpg) | ![Brook 1](09_brook/01_florian_triangle_violin.jpg) | ![Jinbe 1](10_jinbe/01_green_room_tsunami_helm.jpg) |

*Xem chi tiết báo cáo audit lỗi cũ & 8 prompt `v2` nâng cấp tại [luffy_going_merry/README.md](luffy_going_merry/README.md). Xem so sánh 4 phong cách thử nghiệm tại [luffy_style_test/README.md](luffy_style_test/README.md).*
