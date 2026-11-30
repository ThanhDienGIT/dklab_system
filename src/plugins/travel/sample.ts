/**
 * Tour mẫu của ngành du lịch — dùng cho doanh nghiệp demo và nút "Thêm dữ liệu mẫu".
 * (Không đặt tên seed.ts để generator không coi đây là doanh nghiệp demo riêng.)
 */
export type SampleTour = { slug: string; title: string; location: string; departFrom: string; d: number; n: number; price: number; child: number; summary: string; highlights: string[] };

export const SAMPLE_TOURS: SampleTour[] = [
  { slug: "ha-long-du-thuyen-2n1d", title: "Hạ Long – Ngủ đêm du thuyền 5 sao", location: "Quảng Ninh", departFrom: "Hà Nội", d: 2, n: 1, price: 2_890_000, child: 2_190_000,
    summary: "Ngắm kỳ quan vịnh Hạ Long, chèo kayak hang Luồn, ngủ đêm trên du thuyền và tập Tai Chi lúc bình minh.",
    highlights: ["Du thuyền 5 sao, cabin ban công", "Chèo kayak hang Luồn", "Lớp nấu ăn trên boong", "Đón trả tận nơi tại Hà Nội"] },
  { slug: "da-nang-hoi-an-ba-na-3n2d", title: "Đà Nẵng – Hội An – Bà Nà Hills", location: "Đà Nẵng", departFrom: "TP.HCM / Hà Nội", d: 3, n: 2, price: 4_590_000, child: 3_490_000,
    summary: "Cầu Vàng Bà Nà, phố cổ Hội An lung linh đèn lồng, biển Mỹ Khê và bán đảo Sơn Trà.",
    highlights: ["Vé cáp treo Bà Nà + buffet trưa", "Thả đèn hoa đăng sông Hoài", "Khách sạn 4★ gần biển", "Xe đưa đón suốt hành trình"] },
  { slug: "phu-quoc-4n3d", title: "Phú Quốc – Grand World – Hòn Thơm", location: "Kiên Giang", departFrom: "TP.HCM", d: 4, n: 3, price: 6_990_000, child: 5_290_000,
    summary: "Cáp treo vượt biển Hòn Thơm, lặn ngắm san hô An Thới, Grand World và hoàng hôn Sunset Town.",
    highlights: ["Cáp treo vượt biển dài nhất thế giới", "Tour 4 đảo + lặn san hô", "Resort 4★ có hồ bơi", "Vé máy bay khứ hồi"] },
  { slug: "sa-pa-fansipan-3n2d", title: "Sa Pa – Chinh phục Fansipan", location: "Lào Cai", departFrom: "Hà Nội", d: 3, n: 2, price: 3_790_000, child: 2_890_000,
    summary: "Nóc nhà Đông Dương, bản Cát Cát, ruộng bậc thang Mường Hoa và chợ đêm Sa Pa.",
    highlights: ["Vé cáp treo Fansipan", "Xe giường nằm cao cấp", "Homestay view thung lũng", "Lẩu cá hồi đặc sản"] },
  { slug: "mien-tay-can-tho-2n1d", title: "Miền Tây – Cần Thơ – Chợ nổi Cái Răng", location: "Cần Thơ", departFrom: "TP.HCM", d: 2, n: 1, price: 1_890_000, child: 1_290_000,
    summary: "Chợ nổi Cái Răng lúc bình minh, vườn trái cây, đờn ca tài tử và bến Ninh Kiều về đêm.",
    highlights: ["Ghe tham quan chợ nổi", "Vườn trái cây ăn thỏa thích", "Đờn ca tài tử Nam Bộ", "Khách sạn 3★ trung tâm"] },
  { slug: "da-lat-3n2d", title: "Đà Lạt – Thành phố ngàn hoa", location: "Lâm Đồng", departFrom: "TP.HCM", d: 3, n: 2, price: 3_290_000, child: 2_490_000,
    summary: "Đồi chè Cầu Đất, thác Datanla, quảng trường Lâm Viên và săn mây Đồi Đa Phú.",
    highlights: ["Săn mây lúc bình minh", "Máng trượt thác Datanla", "Cà phê view đồi chè", "Xe giường nằm khứ hồi"] },
];
