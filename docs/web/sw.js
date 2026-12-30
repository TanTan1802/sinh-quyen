// Service worker: trang dùng được khi mất mạng sau lần mở đầu.
// - Ảnh (…/anh/…): lấy từ bộ nhớ đệm trước, chưa có thì tải rồi lưu.
// - Mọi thứ khác (HTML, JS, font): lấy từ mạng trước để luôn có bản mới,
//   mất mạng thì dùng bản đã lưu.
const BAN = "sinh-quyen-v1";
// Tên các gói JavaScript của bản này, do scripts/gop_web.mjs điền khi triển khai.
const GOI = [];
const goi_cu = (url) => {
  const ten = new URL(url).pathname.split("/").pop();
  return GOI.length > 0 && /^goi-.*\.js$/.test(ten) && !GOI.includes(ten);
};

self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", (e) =>
  e.waitUntil(
    caches.keys().then((ks) => Promise.all(ks.filter((k) => k !== BAN).map((k) => caches.delete(k))))
      .then(() => caches.open(BAN))
      .then((c) => c.keys().then((rs) => Promise.all(rs.filter((r) => goi_cu(r.url)).map((r) => c.delete(r)))))
      .then(() => self.clients.claim()),
  ),
);

self.addEventListener("fetch", (e) => {
  const r = e.request;
  if (r.method !== "GET" || !r.url.startsWith("http")) return;
  const luu = (res) => {
    if (res.ok || res.type === "opaque") {
      const ban_sao = res.clone();
      caches.open(BAN).then((c) => c.put(r, ban_sao));
    }
    return res;
  };
  if (new URL(r.url).pathname.includes("/anh/")) {
    e.respondWith(caches.match(r).then((c) => c || fetch(r).then(luu)));
  } else {
    e.respondWith(fetch(r).then(luu).catch(() => caches.match(r, { ignoreSearch: true }).then((c) => c || Response.error())));
  }
});
