//// Kiểu dữ liệu cốt lõi: một loài sinh vật và các thuộc tính của nó.
////
//// Gleam không có class hay null. Mọi thứ là *kiểu tùy biến* (custom type)
//// và *bản ghi* (record), và trình biên dịch buộc ta xử lý mọi trường hợp.

import gleam/option.{type Option, None}

/// Giới sinh vật. Nấm (Fungi) là một giới riêng: gần động vật hơn thực
/// vật về mặt tiến hóa, không quang hợp, thành tế bào bằng kitin.
pub type Gioi {
  DongVat
  ThucVat
  Nam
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
/// "Chưa đánh giá" (NE) của IUCN. `TuyetChung` dùng cho cả loài tiền sử
/// (IUCN chỉ xét các loài tuyệt chủng từ năm 1500 trở lại đây).
pub type TinhTrang {
  TuyetChung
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
  /// Phân giải chất hữu cơ (hoại sinh), ký sinh hoặc cộng sinh: cách sống
  /// của phần lớn các loài nấm. Không xếp bậc dinh dưỡng theo chuỗi ăn.
  PhanGiai
}

/// Vị trí của loài trên trục thời gian địa chất.
/// Đơn vị: triệu năm trước (0.0 = hiện tại).
pub type NienDai {
  /// Loài đang sống, không có số liệu hóa thạch đáng chú ý.
  HienDai
  /// "Hóa thạch sống": loài đang sống, thuộc một dòng dõi gần như không đổi
  /// từ `tu` triệu năm trước.
  HoaThachSong(tu: Float, dong_doi: String)
  /// Chỉ còn hóa thạch. Sống trong khoảng `tu` → `den` triệu năm trước.
  DaTuyetChung(tu: Float, den: Float)
}

/// Các mối đe dọa chính, gom theo cách phân nhóm thường thấy trong tài
/// liệu bảo tồn.
pub type MoiDeDoa {
  SanBat
  BayThu
  BuonBan
  MatSinhCanh
  KhaiThac
  ONhiem
  BienDoiKhiHau
  XungDotNguoi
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
    nien_dai: NienDai,
    moi_de_doa: List(MoiDeDoa),
    /// Vườn quốc gia, khu bảo tồn, trung tâm cứu hộ...
    noi_bao_ton: List(String),
    /// Năm loài bị coi là tuyệt chủng tại Việt Nam (vẫn còn ở nơi khác).
    tuyet_chung_vn: Option(Int),
  )
}

/// Giá trị mặc định cho các trường mở rộng, để file dữ liệu ngắn gọn.
pub fn moi(
  ma ma: String,
  ten ten: String,
  phan_loai phan_loai: PhanLoai,
  tinh_trang tinh_trang: TinhTrang,
  che_do_an che_do_an: CheDoAn,
  thuc_an thuc_an: List(String),
  dac_huu_vn dac_huu_vn: Bool,
  ghi_chu ghi_chu: Option(String),
) -> Loai {
  Loai(
    ma:,
    ten:,
    phan_loai:,
    tinh_trang:,
    che_do_an:,
    thuc_an:,
    dac_huu_vn:,
    ghi_chu:,
    nien_dai: HienDai,
    moi_de_doa: [],
    noi_bao_ton: [],
    tuyet_chung_vn: None,
  )
}

pub fn ten_khoa_hoc(l: Loai) -> String {
  l.phan_loai.chi <> " " <> l.phan_loai.loai
}

pub fn dang_song(l: Loai) -> Bool {
  case l.nien_dai {
    DaTuyetChung(..) -> False
    HienDai | HoaThachSong(..) -> True
  }
}

pub fn gioi_sang_chuoi(g: Gioi) -> String {
  case g {
    DongVat -> "Động vật (Animalia)"
    ThucVat -> "Thực vật (Plantae)"
    Nam -> "Nấm (Fungi)"
  }
}

pub fn tinh_trang_sang_chuoi(t: TinhTrang) -> String {
  case t {
    TuyetChung -> "EX – Tuyệt chủng"
    CucKyNguyCap -> "CR – Cực kỳ nguy cấp"
    NguyCap -> "EN – Nguy cấp"
    SapNguyCap -> "VU – Sắp nguy cấp"
    GanBiDeDoa -> "NT – Gần bị đe dọa"
    ItQuanTam -> "LC – Ít quan tâm"
    ThieuDuLieu -> "DD – Thiếu dữ liệu"
    ChuaXacMinh -> "?? – Chưa xác minh"
  }
}

pub fn tinh_trang_ma(t: TinhTrang) -> String {
  case t {
    TuyetChung -> "EX"
    CucKyNguyCap -> "CR"
    NguyCap -> "EN"
    SapNguyCap -> "VU"
    GanBiDeDoa -> "NT"
    ItQuanTam -> "LC"
    ThieuDuLieu -> "DD"
    ChuaXacMinh -> "??"
  }
}

/// Mức "Globally Endangered" (GE) theo thang EDGE: LC=0 … CR=4.
/// Trả `Error` nếu không xếp được (tuyệt chủng, thiếu hoặc chưa có dữ liệu).
pub fn muc_ge(t: TinhTrang) -> Result(Int, Nil) {
  case t {
    CucKyNguyCap -> Ok(4)
    NguyCap -> Ok(3)
    SapNguyCap -> Ok(2)
    GanBiDeDoa -> Ok(1)
    ItQuanTam -> Ok(0)
    TuyetChung | ThieuDuLieu | ChuaXacMinh -> Error(Nil)
  }
}

/// Mức độ đe dọa, để sắp xếp (càng cao càng nguy).
pub fn muc_de_doa(t: TinhTrang) -> Int {
  case t {
    TuyetChung -> 6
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
  case t {
    CucKyNguyCap | NguyCap | SapNguyCap -> True
    _ -> False
  }
}

pub fn che_do_an_sang_chuoi(c: CheDoAn) -> String {
  case c {
    TuDuong -> "Tự dưỡng (quang hợp)"
    AnThucVat -> "Ăn thực vật"
    AnThit -> "Ăn thịt"
    AnTap -> "Ăn tạp"
    PhanGiai -> "Phân giải (hoại sinh, ký sinh hoặc cộng sinh)"
  }
}

pub const tat_ca_moi_de_doa = [
  SanBat,
  BayThu,
  BuonBan,
  MatSinhCanh,
  KhaiThac,
  ONhiem,
  BienDoiKhiHau,
  XungDotNguoi,
]

pub fn moi_de_doa_sang_chuoi(m: MoiDeDoa) -> String {
  case m {
    SanBat -> "Săn bắt"
    BayThu -> "Bẫy thú (bẫy dây)"
    BuonBan -> "Buôn bán trái phép"
    MatSinhCanh -> "Mất sinh cảnh"
    KhaiThac -> "Khai thác quá mức"
    ONhiem -> "Ô nhiễm"
    BienDoiKhiHau -> "Biến đổi khí hậu"
    XungDotNguoi -> "Xung đột với con người"
  }
}

/// Dòng dõi từ giới tới loài, dùng để dựng cây và so họ hàng.
pub fn dong_doi(l: Loai) -> List(String) {
  let p = l.phan_loai
  let gioi = case p.gioi {
    DongVat -> "Animalia"
    ThucVat -> "Plantae"
    Nam -> "Fungi"
  }
  [gioi, p.nganh, p.lop, p.bo, p.ho, p.chi, p.loai]
}

pub const ten_bac = ["Giới", "Ngành", "Lớp", "Bộ", "Họ", "Chi", "Loài"]
