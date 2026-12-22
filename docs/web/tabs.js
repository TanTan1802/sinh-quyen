// Chuyển thẻ: nút trong header, hash trong địa chỉ (#moi-san, #manh-song).
// Mỗi thẻ nghe sự kiện "tab" để chỉ chạy mô phỏng khi được mở.
{
  const HASH = ["", "#moi-san", "#manh-song", "#luoi", "#loai", "#do-vui"];
  const nut = [...document.querySelectorAll('.the-tab [role="tab"]')];
  const chon = (i, ghi = true) => {
    nut.forEach((b, j) => {
      b.setAttribute("aria-selected", String(i === j));
      b.tabIndex = i === j ? 0 : -1;
      document.getElementById("trang-" + (j + 1)).hidden = i !== j;
      document.getElementById("dau-" + (j + 1)).hidden = i !== j;
    });
    const h1 = document.querySelector(`#dau-${i + 1} h1`);
    if (h1) document.title = `${h1.textContent} · Sinh Quyển`;
    if (ghi) history.replaceState(null, "", HASH[i] || location.pathname + location.search);
    window.dispatchEvent(new CustomEvent("tab", { detail: i }));
  };
  nut.forEach((b, i) => {
    b.addEventListener("click", () => chon(i));
    b.addEventListener("keydown", (e) => {
      const d = e.key === "ArrowRight" ? 1 : e.key === "ArrowLeft" ? -1 : 0;
      if (!d) return;
      const j = (i + d + nut.length) % nut.length;
      chon(j);
      nut[j].focus();
    });
  });
  // "#loai/ho" mở thẻ Các loài rồi hồ sơ loài (loai.js đọc phần sau dấu /).
  const theo_hash = () => chon(Math.max(0, HASH.indexOf(location.hash.split("/")[0])), false);
  window.addEventListener("hashchange", theo_hash);
  theo_hash();
}
