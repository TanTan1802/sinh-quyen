//// Kiểu dữ liệu cốt lõi: một loài sinh vật và các thuộc tính của nó.
////
//// Gleam không có class hay null. Mọi thứ là *kiểu tùy biến* (custom type)
//// và *bản ghi* (record), và trình biên dịch buộc ta xử lý mọi trường hợp.

import gleam/option.{type Option}

/// Giới sinh vật. Dự án chỉ có Động vật và Thực vật.
pub type Gioi {
  DongVat
  ThucVat
}

/// Bảy bậc phân loại chính của Linnaeus.
pub type PhanLoai {
  PhanLoai(
    gioi: Gioi,
    nganh: String,
    lop: String,
    bo: String,
    ho: String,
    chi: String,
    loai: String,
  )
}

/// Tình trạng trong Sách Đỏ IUCN.
/// `ChuaXacMinh` nghĩa là dự án chưa kiểm chứng số liệu, không phải
/// "Chưa đánh giá" (NE) của IUCN.
pub type TinhTrang {
  CucKyNguyCap
  NguyCap
  SapNguyCap
  GanBiDeDoa
  ItQuanTam
  ThieuDuLieu
  ChuaXacMinh
}

/// Cách sinh vật lấy năng lượng.
pub type CheDoAn {
  TuDuong
  AnThucVat
  AnThit
  AnTap
}

pub type Loai {
  Loai(
    /// Mã ngắn không dấu, dùng trên dòng lệnh: "ho", "sao-la"...
    ma: String,
    ten: String,
    phan_loai: PhanLoai,
    tinh_trang: TinhTrang,
    che_do_an: CheDoAn,
    /// Danh sách `ma` của những loài mà loài này ăn.
    thuc_an: List(String),
    dac_huu_vn: Bool,
    ghi_chu: Option(String),
  )
}

pub fn ten_khoa_hoc(l: Loai) -> String {
  l.phan_loai.chi <> " " <> l.phan_loai.loai
}

pub fn gioi_sang_chuoi(g: Gioi) -> String {
  case g {
    DongVat -> "Động vật (Animalia)"
    ThucVat -> "Thực vật (Plantae)"
  }
}

pub fn tinh_trang_sang_chuoi(t: TinhTrang) -> String {
  case t {
    CucKyNguyCap -> "CR – Cực kỳ nguy cấp"
    NguyCap -> "EN – Nguy cấp"
    SapNguyCap -> "VU – Sắp nguy cấp"
    GanBiDeDoa -> "NT – Gần bị đe dọa"
    ItQuanTam -> "LC – Ít quan tâm"
    ThieuDuLieu -> "DD – Thiếu dữ liệu"
    ChuaXacMinh -> "?? – Chưa xác minh"
  }
}

/// Mức độ đe dọa, để sắp xếp (càng cao càng nguy).
pub fn muc_de_doa(t: TinhTrang) -> Int {
  case t {
    CucKyNguyCap -> 5
    NguyCap -> 4
    SapNguyCap -> 3
    GanBiDeDoa -> 2
    ItQuanTam -> 1
    ThieuDuLieu | ChuaXacMinh -> 0
  }
}

/// CR, EN và VU được IUCN gộp chung là "bị đe dọa" (threatened).
pub fn bi_de_doa(t: TinhTrang) -> Bool {
  muc_de_doa(t) >= 3
}

pub fn che_do_an_sang_chuoi(c: CheDoAn) -> String {
  case c {
    TuDuong -> "Tự dưỡng (quang hợp)"
    AnThucVat -> "Ăn thực vật"
    AnThit -> "Ăn thịt"
    AnTap -> "Ăn tạp"
  }
}

/// Dòng dõi từ giới tới loài, dùng để dựng cây và so họ hàng.
pub fn dong_doi(l: Loai) -> List(String) {
  let p = l.phan_loai
  let gioi = case p.gioi {
    DongVat -> "Animalia"
    ThucVat -> "Plantae"
  }
  [gioi, p.nganh, p.lop, p.bo, p.ho, p.chi, p.loai]
}

pub const ten_bac = ["Giới", "Ngành", "Lớp", "Bộ", "Họ", "Chi", "Loài"]
