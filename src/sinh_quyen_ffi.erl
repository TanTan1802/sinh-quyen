%% Bản Erlang/BEAM của sinh_quyen_ffi.mjs và sinh_quyen_node.mjs.
%% json:decode cần OTP 27 trở lên (thư viện chuẩn của Gleam cũng vậy).
-module(sinh_quyen_ffi).
-export([mu/1, json_doc/1, bo_dau/1, argv/0, co_mau/0, doc_tep/1, ghi_tep/2]).

%% JavaScript trả Infinity khi tràn số; BEAM thì báo lỗi badarith. Chặn ở số
%% thực lớn nhất để hàm luôn trả về một số.
mu(X) when X > 709.782712893384 -> 1.7976931348623157e308;
mu(X) -> math:exp(X).

%% JSON → Dynamic; null thành nil như Gleam quy ước.
json_doc(S) ->
    try json:decode(S, ok, #{null => nil}) of
        {V, ok, Con} ->
            case string:trim(Con) of
                <<>> -> {ok, V};
                _ -> {error, <<"còn dữ liệu thừa sau giá trị JSON"/utf8>>}
            end
    catch
        error:unexpected_end -> {error, <<"hết dữ liệu giữa chừng"/utf8>>};
        error:{invalid_byte, B} ->
            {error, unicode:characters_to_binary(io_lib:format("ký tự không hợp lệ (byte ~B)", [B]))};
        error:{unexpected_sequence, B} ->
            {error, <<"chuỗi không hợp lệ: "/utf8, B/binary>>}
    end.

%% Bỏ dấu tiếng Việt: "xâm hại" → "xam hai", "đ" → "d".
bo_dau(S) ->
    << <<(khong_dau(C))/utf8>>
       || <<C/utf8>> <= unicode:characters_to_nfd_binary(S), C < 16#300 orelse C > 16#36F >>.

khong_dau($đ) -> $d;
khong_dau($Đ) -> $D;
khong_dau(C) -> C.

%% Khi máy không đặt locale UTF-8, mỗi byte của tham số thành một ký tự
%% latin1 ("rùa" → "rÃ¹a"), nên ghép lại đúng các byte gốc.
argv() ->
    [tham_so(A) || A <- init:get_plain_arguments()].

tham_so(A) ->
    case file:native_name_encoding() of
        latin1 -> list_to_binary(A);
        utf8 -> unicode:characters_to_binary(A)
    end.

%% Theo NO_COLOR / FORCE_COLOR như bản Node; còn lại chỉ tô màu trên terminal.
co_mau() ->
    case {os:getenv("NO_COLOR", ""), os:getenv("FORCE_COLOR", "")} of
        {[_ | _], _} -> false;
        {_, [_ | _]} -> true;
        _ -> case io:columns() of {ok, _} -> true; _ -> false end
    end.

doc_tep(P) ->
    case file:read_file(P) of
        {ok, B} ->
            case unicode:characters_to_binary(B) of
                U when is_binary(U) -> {ok, U};
                _ -> {error, <<"tệp không phải UTF-8: "/utf8, P/binary>>}
            end;
        {error, E} -> loi(E, P)
    end.

ghi_tep(P, NoiDung) ->
    case filelib:ensure_dir(P) of
        ok ->
            case file:write_file(P, NoiDung) of
                ok -> {ok, nil};
                {error, E} -> loi(E, P)
            end;
        {error, E} -> loi(E, P)
    end.

%% "ENOENT: no such file or directory, '...'", cùng dạng với Node.
loi(E, P) ->
    {error, unicode:characters_to_binary(
        [string:uppercase(atom_to_list(E)), ": ", file:format_error(E), ", open '", P, "'"])}.
