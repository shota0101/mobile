#!/bin/bash

# スタート時刻の入力
read -p "スタートの時（空欄で現在時刻）: " start_h
if [ -z "$start_h" ]; then
    start_h=$(date +%H)
    start_m=$(date +%M)
    echo "-> スタート時刻を現在時刻 (${start_h}:${start_m}) に設定しました"
else
    read -p "スタートの分: " start_m
    start_m=${start_m:-0}
fi

# 終了時刻の入力
read -p "終了の時（空欄で翌日の7:50）: " end_h
if [ -z "$end_h" ]; then
    end_h=7
    end_m=50
    is_next_day_default=true
    echo "-> 終了時刻を翌日の 07:50 に設定しました"
else
    read -p "終了の分: " end_m
    end_m=${end_m:-0}
    is_next_day_default=false
fi

# 08や09が8進数としてエラーになるのを防ぐため 10# を付けて分換算
start_total=$(( 10#$start_h * 60 + 10#$start_m ))
end_total=$(( 10#$end_h * 60 + 10#$end_m ))

# 翌日扱いの加算処理
if [ "$is_next_day_default" = true ]; then
    # 空欄時は無条件で「翌日の7:50」として計算
    end_total=$(( end_total + 1440 ))
elif [ "$end_total" -lt "$start_total" ]; then
    # 終了時刻がスタート時刻より前の場合、日跨ぎ（翌日）とみなす
    end_total=$(( end_total + 1440 ))
fi

diff=$(( end_total - start_total ))

echo "--------------------------------"
echo "経過時間: ${diff} 分"

