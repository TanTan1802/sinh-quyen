//// Chạy các lần mô phỏng độc lập cùng lúc trên BEAM, mỗi luồng một tiến trình.
////
//// Mỗi lần lặp có hạt ngẫu nhiên riêng (`ngau_so.tach`) và kết quả trả về theo
//// đúng thứ tự đầu vào, nên số luồng không làm đổi kết quả. Trên JavaScript
//// (Node, trình duyệt) hàm chạy tuần tự như `list.map`.

import gleam/int
import gleam/list

/// Như `list.map`, nhưng chia cho nhiều tiến trình khi chạy trên BEAM. `f` phải
/// là hàm thuần. Gọi lồng nhau thì chỉ tầng ngoài chạy song song. Số luồng là
/// số nhân CPU, hoặc theo biến môi trường SINH_QUYEN_LUONG.
@external(erlang, "sinh_quyen_song_song", "anh_xa")
pub fn anh_xa(xs: List(a), f: fn(a) -> b) -> List(b) {
  list.map(xs, f)
}

/// [f(0), f(1), …, f(n − 1)].
pub fn lap(n: Int, f: fn(Int) -> b) -> List(b) {
  int.range(0, n, [], fn(acc, i) { [i, ..acc] })
  |> list.reverse
  |> anh_xa(f)
}
