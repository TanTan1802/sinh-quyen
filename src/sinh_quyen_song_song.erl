%% list.map song song cho sinh_quyen/song_song.gleam.
-module(sinh_quyen_song_song).
-export([anh_xa/2, so_luong/0]).

-define(TRONG_LUONG, sinh_quyen_trong_luong).

anh_xa(Xs, F) ->
    N = length(Xs),
    %% Đang ở trong một luồng thì chạy tuần tự: tầng ngoài đã dùng hết nhân.
    Luong = case get(?TRONG_LUONG) of
        true -> 1;
        _ -> min(N, so_luong())
    end,
    case Luong =< 1 of
        true -> lists:map(F, Xs);
        false -> chia(list_to_tuple(Xs), N, F, Luong)
    end.

%% Các luồng lấy việc từ một bộ đếm chung, nên việc dài ngắn khác nhau vẫn chia
%% đều. Hàm F và đầu vào chỉ chép sang mỗi luồng một lần.
chia(Viec, N, F, Luong) ->
    Dem = atomics:new(1, []),
    %% Địa chỉ nhận tạm thời: hủy đi thì thông điệp đến muộn bị bỏ luôn.
    The = alias(),
    Con = [spawn_link(fun() ->
                put(?TRONG_LUONG, true),
                The ! {The, self(), try {xong, lam(Viec, N, F, Dem, [])}
                                    catch L:E:S -> {hong, L, E, S} end}
            end) || _ <- lists:seq(1, Luong)],
    Kq = lists:append(gom(Con, Con, The, [])),
    don(The, Con),
    [V || {_, V} <- lists:keysort(1, Kq)].

lam(Viec, N, F, Dem, Acc) ->
    case atomics:add_get(Dem, 1, 1) of
        I when I > N -> Acc;
        I -> lam(Viec, N, F, Dem, [{I, F(element(I, Viec))} | Acc])
    end.

%% Một luồng gặp lỗi: dừng các luồng còn lại rồi ném lại đúng lỗi đó, như khi
%% chạy tuần tự.
gom(_, [], _, Acc) -> Acc;
gom(Con, [_ | Con_lai], The, Acc) ->
    receive
        {The, _, {xong, Kq}} -> gom(Con, Con_lai, The, [Kq | Acc]);
        {The, _, {hong, L, E, S}} ->
            don(The, Con),
            erlang:raise(L, E, S)
    end.

%% Không để lại gì trong hộp thư, kể cả khi tiến trình gọi có trap_exit.
don(The, Con) ->
    unalias(The),
    [begin
         unlink(P),
         exit(P, kill),
         receive {'EXIT', P, _} -> ok after 0 -> ok end
     end || P <- Con],
    xa(The).

xa(The) ->
    receive {The, _, _} -> xa(The) after 0 -> ok end.

so_luong() ->
    case string:to_integer(os:getenv("SINH_QUYEN_LUONG", "")) of
        {K, ""} when is_integer(K), K >= 1 -> K;
        _ -> erlang:system_info(schedulers_online)
    end.
