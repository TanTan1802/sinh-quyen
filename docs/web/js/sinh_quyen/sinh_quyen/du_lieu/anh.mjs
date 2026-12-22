import * as $list from "../../../gleam_stdlib/gleam/list.mjs";
import { toList, CustomType as $CustomType } from "../../gleam.mjs";

export class Anh extends $CustomType {
  constructor(ma, tep, tac_gia, giay_phep, link_giay_phep, trang_anh, wiki, wiki_vi, natgeo) {
    super();
    this.ma = ma;
    this.tep = tep;
    this.tac_gia = tac_gia;
    this.giay_phep = giay_phep;
    this.link_giay_phep = link_giay_phep;
    this.trang_anh = trang_anh;
    this.wiki = wiki;
    this.wiki_vi = wiki_vi;
    this.natgeo = natgeo;
  }
}
export const Anh$Anh = (ma, tep, tac_gia, giay_phep, link_giay_phep, trang_anh, wiki, wiki_vi, natgeo) =>
  new Anh(ma,
  tep,
  tac_gia,
  giay_phep,
  link_giay_phep,
  trang_anh,
  wiki,
  wiki_vi,
  natgeo);
export const Anh$isAnh = (value) => value instanceof Anh;
export const Anh$Anh$ma = (value) => value.ma;
export const Anh$Anh$0 = (value) => value.ma;
export const Anh$Anh$tep = (value) => value.tep;
export const Anh$Anh$1 = (value) => value.tep;
export const Anh$Anh$tac_gia = (value) => value.tac_gia;
export const Anh$Anh$2 = (value) => value.tac_gia;
export const Anh$Anh$giay_phep = (value) => value.giay_phep;
export const Anh$Anh$3 = (value) => value.giay_phep;
export const Anh$Anh$link_giay_phep = (value) => value.link_giay_phep;
export const Anh$Anh$4 = (value) => value.link_giay_phep;
export const Anh$Anh$trang_anh = (value) => value.trang_anh;
export const Anh$Anh$5 = (value) => value.trang_anh;
export const Anh$Anh$wiki = (value) => value.wiki;
export const Anh$Anh$6 = (value) => value.wiki;
export const Anh$Anh$wiki_vi = (value) => value.wiki_vi;
export const Anh$Anh$7 = (value) => value.wiki_vi;
export const Anh$Anh$natgeo = (value) => value.natgeo;
export const Anh$Anh$8 = (value) => value.natgeo;

export function tat_ca() {
  return toList([
    new Anh(
      "bao-hoa-mai",
      "bao-hoa-mai.jpg",
      "Atul.rewild",
      "CC BY-SA 4.0",
      "https://creativecommons.org/licenses/by-sa/4.0",
      "https://commons.wikimedia.org/wiki/File:Melanistic_leopard_at_Tadoba.jpg",
      "https://en.wikipedia.org/wiki/Panthera_pardus",
      "",
      "",
    ),
    new Anh(
      "gau-ngua",
      "gau-ngua.jpg",
      "Dev Jadiya",
      "CC0",
      "http://creativecommons.org/publicdomain/zero/1.0/deed.en",
      "https://commons.wikimedia.org/wiki/File:Demo_of_white_lioness_and_black_beer.jpg",
      "https://en.wikipedia.org/wiki/Ursus_thibetanus",
      "",
      "",
    ),
    new Anh(
      "ho",
      "ho.jpg",
      "Himel140",
      "CC BY-SA 4.0",
      "https://creativecommons.org/licenses/by-sa/4.0",
      "https://commons.wikimedia.org/wiki/File:HML_8946_(final).jpg",
      "https://en.wikipedia.org/wiki/Panthera_tigris",
      "",
      "",
    ),
  ]);
}

export function cua(ma) {
  return $list.find(tat_ca(), (a) => { return a.ma === ma; });
}
