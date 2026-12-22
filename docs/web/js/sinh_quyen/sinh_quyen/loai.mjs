import * as $option from "../../gleam_stdlib/gleam/option.mjs";
import { None } from "../../gleam_stdlib/gleam/option.mjs";
import { Ok, Error, toList, CustomType as $CustomType } from "../gleam.mjs";

export class DongVat extends $CustomType {}
export const Gioi$DongVat = () => new DongVat();
export const Gioi$isDongVat = (value) => value instanceof DongVat;

export class ThucVat extends $CustomType {}
export const Gioi$ThucVat = () => new ThucVat();
export const Gioi$isThucVat = (value) => value instanceof ThucVat;

export class Nam extends $CustomType {}
export const Gioi$Nam = () => new Nam();
export const Gioi$isNam = (value) => value instanceof Nam;

export class PhanLoai extends $CustomType {
  constructor(gioi, nganh, lop, bo, ho, chi, loai) {
    super();
    this.gioi = gioi;
    this.nganh = nganh;
    this.lop = lop;
    this.bo = bo;
    this.ho = ho;
    this.chi = chi;
    this.loai = loai;
  }
}
export const PhanLoai$PhanLoai = (gioi, nganh, lop, bo, ho, chi, loai) =>
  new PhanLoai(gioi, nganh, lop, bo, ho, chi, loai);
export const PhanLoai$isPhanLoai = (value) => value instanceof PhanLoai;
export const PhanLoai$PhanLoai$gioi = (value) => value.gioi;
export const PhanLoai$PhanLoai$0 = (value) => value.gioi;
export const PhanLoai$PhanLoai$nganh = (value) => value.nganh;
export const PhanLoai$PhanLoai$1 = (value) => value.nganh;
export const PhanLoai$PhanLoai$lop = (value) => value.lop;
export const PhanLoai$PhanLoai$2 = (value) => value.lop;
export const PhanLoai$PhanLoai$bo = (value) => value.bo;
export const PhanLoai$PhanLoai$3 = (value) => value.bo;
export const PhanLoai$PhanLoai$ho = (value) => value.ho;
export const PhanLoai$PhanLoai$4 = (value) => value.ho;
export const PhanLoai$PhanLoai$chi = (value) => value.chi;
export const PhanLoai$PhanLoai$5 = (value) => value.chi;
export const PhanLoai$PhanLoai$loai = (value) => value.loai;
export const PhanLoai$PhanLoai$6 = (value) => value.loai;

export class TuyetChung extends $CustomType {}
export const TinhTrang$TuyetChung = () => new TuyetChung();
export const TinhTrang$isTuyetChung = (value) => value instanceof TuyetChung;

export class CucKyNguyCap extends $CustomType {}
export const TinhTrang$CucKyNguyCap = () => new CucKyNguyCap();
export const TinhTrang$isCucKyNguyCap = (value) =>
  value instanceof CucKyNguyCap;

export class NguyCap extends $CustomType {}
export const TinhTrang$NguyCap = () => new NguyCap();
export const TinhTrang$isNguyCap = (value) => value instanceof NguyCap;

export class SapNguyCap extends $CustomType {}
export const TinhTrang$SapNguyCap = () => new SapNguyCap();
export const TinhTrang$isSapNguyCap = (value) => value instanceof SapNguyCap;

export class GanBiDeDoa extends $CustomType {}
export const TinhTrang$GanBiDeDoa = () => new GanBiDeDoa();
export const TinhTrang$isGanBiDeDoa = (value) => value instanceof GanBiDeDoa;

export class ItQuanTam extends $CustomType {}
export const TinhTrang$ItQuanTam = () => new ItQuanTam();
export const TinhTrang$isItQuanTam = (value) => value instanceof ItQuanTam;

export class ThieuDuLieu extends $CustomType {}
export const TinhTrang$ThieuDuLieu = () => new ThieuDuLieu();
export const TinhTrang$isThieuDuLieu = (value) => value instanceof ThieuDuLieu;

export class ChuaXacMinh extends $CustomType {}
export const TinhTrang$ChuaXacMinh = () => new ChuaXacMinh();
export const TinhTrang$isChuaXacMinh = (value) => value instanceof ChuaXacMinh;

export class TuDuong extends $CustomType {}
export const CheDoAn$TuDuong = () => new TuDuong();
export const CheDoAn$isTuDuong = (value) => value instanceof TuDuong;

export class AnThucVat extends $CustomType {}
export const CheDoAn$AnThucVat = () => new AnThucVat();
export const CheDoAn$isAnThucVat = (value) => value instanceof AnThucVat;

export class AnThit extends $CustomType {}
export const CheDoAn$AnThit = () => new AnThit();
export const CheDoAn$isAnThit = (value) => value instanceof AnThit;

export class AnTap extends $CustomType {}
export const CheDoAn$AnTap = () => new AnTap();
export const CheDoAn$isAnTap = (value) => value instanceof AnTap;

export class PhanGiai extends $CustomType {}
export const CheDoAn$PhanGiai = () => new PhanGiai();
export const CheDoAn$isPhanGiai = (value) => value instanceof PhanGiai;

export class HienDai extends $CustomType {}
export const NienDai$HienDai = () => new HienDai();
export const NienDai$isHienDai = (value) => value instanceof HienDai;

/**
 * "Hóa thạch sống": loài đang sống, thuộc một dòng dõi gần như không đổi
 * từ `tu` triệu năm trước.
 */
export class HoaThachSong extends $CustomType {
  constructor(tu, dong_doi) {
    super();
    this.tu = tu;
    this.dong_doi = dong_doi;
  }
}
export const NienDai$HoaThachSong = (tu, dong_doi) =>
  new HoaThachSong(tu, dong_doi);
export const NienDai$isHoaThachSong = (value) => value instanceof HoaThachSong;
export const NienDai$HoaThachSong$tu = (value) => value.tu;
export const NienDai$HoaThachSong$0 = (value) => value.tu;
export const NienDai$HoaThachSong$dong_doi = (value) => value.dong_doi;
export const NienDai$HoaThachSong$1 = (value) => value.dong_doi;

/**
 * Chỉ còn hóa thạch. Sống trong khoảng `tu` → `den` triệu năm trước.
 */
export class DaTuyetChung extends $CustomType {
  constructor(tu, den) {
    super();
    this.tu = tu;
    this.den = den;
  }
}
export const NienDai$DaTuyetChung = (tu, den) => new DaTuyetChung(tu, den);
export const NienDai$isDaTuyetChung = (value) => value instanceof DaTuyetChung;
export const NienDai$DaTuyetChung$tu = (value) => value.tu;
export const NienDai$DaTuyetChung$0 = (value) => value.tu;
export const NienDai$DaTuyetChung$den = (value) => value.den;
export const NienDai$DaTuyetChung$1 = (value) => value.den;

export class SanBat extends $CustomType {}
export const MoiDeDoa$SanBat = () => new SanBat();
export const MoiDeDoa$isSanBat = (value) => value instanceof SanBat;

export class BayThu extends $CustomType {}
export const MoiDeDoa$BayThu = () => new BayThu();
export const MoiDeDoa$isBayThu = (value) => value instanceof BayThu;

export class BuonBan extends $CustomType {}
export const MoiDeDoa$BuonBan = () => new BuonBan();
export const MoiDeDoa$isBuonBan = (value) => value instanceof BuonBan;

export class MatSinhCanh extends $CustomType {}
export const MoiDeDoa$MatSinhCanh = () => new MatSinhCanh();
export const MoiDeDoa$isMatSinhCanh = (value) => value instanceof MatSinhCanh;

export class KhaiThac extends $CustomType {}
export const MoiDeDoa$KhaiThac = () => new KhaiThac();
export const MoiDeDoa$isKhaiThac = (value) => value instanceof KhaiThac;

export class ONhiem extends $CustomType {}
export const MoiDeDoa$ONhiem = () => new ONhiem();
export const MoiDeDoa$isONhiem = (value) => value instanceof ONhiem;

export class BienDoiKhiHau extends $CustomType {}
export const MoiDeDoa$BienDoiKhiHau = () => new BienDoiKhiHau();
export const MoiDeDoa$isBienDoiKhiHau = (value) =>
  value instanceof BienDoiKhiHau;

export class XungDotNguoi extends $CustomType {}
export const MoiDeDoa$XungDotNguoi = () => new XungDotNguoi();
export const MoiDeDoa$isXungDotNguoi = (value) => value instanceof XungDotNguoi;

export class Loai extends $CustomType {
  constructor(ma, ten, phan_loai, tinh_trang, che_do_an, thuc_an, dac_huu_vn, ghi_chu, nien_dai, moi_de_doa, noi_bao_ton, tuyet_chung_vn) {
    super();
    this.ma = ma;
    this.ten = ten;
    this.phan_loai = phan_loai;
    this.tinh_trang = tinh_trang;
    this.che_do_an = che_do_an;
    this.thuc_an = thuc_an;
    this.dac_huu_vn = dac_huu_vn;
    this.ghi_chu = ghi_chu;
    this.nien_dai = nien_dai;
    this.moi_de_doa = moi_de_doa;
    this.noi_bao_ton = noi_bao_ton;
    this.tuyet_chung_vn = tuyet_chung_vn;
  }
}
export const Loai$Loai = (ma, ten, phan_loai, tinh_trang, che_do_an, thuc_an, dac_huu_vn, ghi_chu, nien_dai, moi_de_doa, noi_bao_ton, tuyet_chung_vn) =>
  new Loai(ma,
  ten,
  phan_loai,
  tinh_trang,
  che_do_an,
  thuc_an,
  dac_huu_vn,
  ghi_chu,
  nien_dai,
  moi_de_doa,
  noi_bao_ton,
  tuyet_chung_vn);
export const Loai$isLoai = (value) => value instanceof Loai;
export const Loai$Loai$ma = (value) => value.ma;
export const Loai$Loai$0 = (value) => value.ma;
export const Loai$Loai$ten = (value) => value.ten;
export const Loai$Loai$1 = (value) => value.ten;
export const Loai$Loai$phan_loai = (value) => value.phan_loai;
export const Loai$Loai$2 = (value) => value.phan_loai;
export const Loai$Loai$tinh_trang = (value) => value.tinh_trang;
export const Loai$Loai$3 = (value) => value.tinh_trang;
export const Loai$Loai$che_do_an = (value) => value.che_do_an;
export const Loai$Loai$4 = (value) => value.che_do_an;
export const Loai$Loai$thuc_an = (value) => value.thuc_an;
export const Loai$Loai$5 = (value) => value.thuc_an;
export const Loai$Loai$dac_huu_vn = (value) => value.dac_huu_vn;
export const Loai$Loai$6 = (value) => value.dac_huu_vn;
export const Loai$Loai$ghi_chu = (value) => value.ghi_chu;
export const Loai$Loai$7 = (value) => value.ghi_chu;
export const Loai$Loai$nien_dai = (value) => value.nien_dai;
export const Loai$Loai$8 = (value) => value.nien_dai;
export const Loai$Loai$moi_de_doa = (value) => value.moi_de_doa;
export const Loai$Loai$9 = (value) => value.moi_de_doa;
export const Loai$Loai$noi_bao_ton = (value) => value.noi_bao_ton;
export const Loai$Loai$10 = (value) => value.noi_bao_ton;
export const Loai$Loai$tuyet_chung_vn = (value) => value.tuyet_chung_vn;
export const Loai$Loai$11 = (value) => value.tuyet_chung_vn;

export const tat_ca_moi_de_doa = /* @__PURE__ */ toList([
  /* @__PURE__ */ new SanBat(),
  /* @__PURE__ */ new BayThu(),
  /* @__PURE__ */ new BuonBan(),
  /* @__PURE__ */ new MatSinhCanh(),
  /* @__PURE__ */ new KhaiThac(),
  /* @__PURE__ */ new ONhiem(),
  /* @__PURE__ */ new BienDoiKhiHau(),
  /* @__PURE__ */ new XungDotNguoi(),
]);

export const ten_bac = /* @__PURE__ */ toList([
  "Giới",
  "Ngành",
  "Lớp",
  "Bộ",
  "Họ",
  "Chi",
  "Loài",
]);

/**
 * Giá trị mặc định cho các trường mở rộng, để file dữ liệu ngắn gọn.
 */
export function moi(
  ma,
  ten,
  phan_loai,
  tinh_trang,
  che_do_an,
  thuc_an,
  dac_huu_vn,
  ghi_chu
) {
  return new Loai(
    ma,
    ten,
    phan_loai,
    tinh_trang,
    che_do_an,
    thuc_an,
    dac_huu_vn,
    ghi_chu,
    new HienDai(),
    toList([]),
    toList([]),
    new None(),
  );
}

export function ten_khoa_hoc(l) {
  return (l.phan_loai.chi + " ") + l.phan_loai.loai;
}

export function dang_song(l) {
  let $ = l.nien_dai;
  if ($ instanceof HienDai) {
    return true;
  } else if ($ instanceof HoaThachSong) {
    return true;
  } else {
    return false;
  }
}

export function gioi_sang_chuoi(g) {
  if (g instanceof DongVat) {
    return "Động vật (Animalia)";
  } else if (g instanceof ThucVat) {
    return "Thực vật (Plantae)";
  } else {
    return "Nấm (Fungi)";
  }
}

export function tinh_trang_sang_chuoi(t) {
  if (t instanceof TuyetChung) {
    return "EX – Tuyệt chủng";
  } else if (t instanceof CucKyNguyCap) {
    return "CR – Cực kỳ nguy cấp";
  } else if (t instanceof NguyCap) {
    return "EN – Nguy cấp";
  } else if (t instanceof SapNguyCap) {
    return "VU – Sắp nguy cấp";
  } else if (t instanceof GanBiDeDoa) {
    return "NT – Gần bị đe dọa";
  } else if (t instanceof ItQuanTam) {
    return "LC – Ít quan tâm";
  } else if (t instanceof ThieuDuLieu) {
    return "DD – Thiếu dữ liệu";
  } else {
    return "?? – Chưa xác minh";
  }
}

export function tinh_trang_ma(t) {
  if (t instanceof TuyetChung) {
    return "EX";
  } else if (t instanceof CucKyNguyCap) {
    return "CR";
  } else if (t instanceof NguyCap) {
    return "EN";
  } else if (t instanceof SapNguyCap) {
    return "VU";
  } else if (t instanceof GanBiDeDoa) {
    return "NT";
  } else if (t instanceof ItQuanTam) {
    return "LC";
  } else if (t instanceof ThieuDuLieu) {
    return "DD";
  } else {
    return "??";
  }
}

/**
 * Mức "Globally Endangered" (GE) theo thang EDGE: LC=0 … CR=4.
 * Trả `Error` nếu không xếp được (tuyệt chủng, thiếu hoặc chưa có dữ liệu).
 */
export function muc_ge(t) {
  if (t instanceof TuyetChung) {
    return new Error(undefined);
  } else if (t instanceof CucKyNguyCap) {
    return new Ok(4);
  } else if (t instanceof NguyCap) {
    return new Ok(3);
  } else if (t instanceof SapNguyCap) {
    return new Ok(2);
  } else if (t instanceof GanBiDeDoa) {
    return new Ok(1);
  } else if (t instanceof ItQuanTam) {
    return new Ok(0);
  } else if (t instanceof ThieuDuLieu) {
    return new Error(undefined);
  } else {
    return new Error(undefined);
  }
}

/**
 * Mức độ đe dọa, để sắp xếp (càng cao càng nguy).
 */
export function muc_de_doa(t) {
  if (t instanceof TuyetChung) {
    return 6;
  } else if (t instanceof CucKyNguyCap) {
    return 5;
  } else if (t instanceof NguyCap) {
    return 4;
  } else if (t instanceof SapNguyCap) {
    return 3;
  } else if (t instanceof GanBiDeDoa) {
    return 2;
  } else if (t instanceof ItQuanTam) {
    return 1;
  } else if (t instanceof ThieuDuLieu) {
    return 0;
  } else {
    return 0;
  }
}

/**
 * CR, EN và VU được IUCN gộp chung là "bị đe dọa" (threatened).
 */
export function bi_de_doa(t) {
  if (t instanceof CucKyNguyCap) {
    return true;
  } else if (t instanceof NguyCap) {
    return true;
  } else if (t instanceof SapNguyCap) {
    return true;
  } else {
    return false;
  }
}

export function che_do_an_sang_chuoi(c) {
  if (c instanceof TuDuong) {
    return "Tự dưỡng (quang hợp)";
  } else if (c instanceof AnThucVat) {
    return "Ăn thực vật";
  } else if (c instanceof AnThit) {
    return "Ăn thịt";
  } else if (c instanceof AnTap) {
    return "Ăn tạp";
  } else {
    return "Phân giải (hoại sinh, ký sinh hoặc cộng sinh)";
  }
}

export function moi_de_doa_sang_chuoi(m) {
  if (m instanceof SanBat) {
    return "Săn bắt";
  } else if (m instanceof BayThu) {
    return "Bẫy thú (bẫy dây)";
  } else if (m instanceof BuonBan) {
    return "Buôn bán trái phép";
  } else if (m instanceof MatSinhCanh) {
    return "Mất sinh cảnh";
  } else if (m instanceof KhaiThac) {
    return "Khai thác quá mức";
  } else if (m instanceof ONhiem) {
    return "Ô nhiễm";
  } else if (m instanceof BienDoiKhiHau) {
    return "Biến đổi khí hậu";
  } else {
    return "Xung đột với con người";
  }
}

/**
 * Dòng dõi từ giới tới loài, dùng để dựng cây và so họ hàng.
 */
export function dong_doi(l) {
  let p = l.phan_loai;
  let _block;
  let $ = p.gioi;
  if ($ instanceof DongVat) {
    _block = "Animalia";
  } else if ($ instanceof ThucVat) {
    _block = "Plantae";
  } else {
    _block = "Fungi";
  }
  let gioi = _block;
  return toList([gioi, p.nganh, p.lop, p.bo, p.ho, p.chi, p.loai]);
}
