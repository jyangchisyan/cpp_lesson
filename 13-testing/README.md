# 測試與除錯

從第 62 課開始，練習不只看程式「能跑」，還要用具體測試確認結果。核取方框用來記錄重新閱讀的進度，不代表練習尚未完成。

- [ ] [**第 62 課：用 `assert` 檢查函式結果**](lesson-62.md) — 以斷言檢查預期值，測試及格判斷在 `59`、`60` 等邊界分數是否正確。練習：[pass_test.cpp](pass_test.cpp)。
- [ ] [**第 63 課：閱讀編譯警告**](lesson-63.md) — 用 `-Wall -Wextra` 找出未使用變數與把 `=` 寫在條件中的問題；練習：[warning_practice.cpp](warning_practice.cpp)。
- [ ] [**第 64 課：設計邊界值測試**](lesson-64.md) — 檢查有效分數範圍的兩側：`-1`、`0`、`100`、`101`；練習：[score_range_test.cpp](score_range_test.cpp)。
- [ ] [**第 65 課：一個指令重跑所有測試**](lesson-65.md) — 用 `run_tests.sh` 分別編譯與執行兩份測試，失敗時停止；練習：[run_tests.sh](run_tests.sh)。
- [ ] [**第 66 課：用固定輸入比對程式輸出**](lesson-66.md) — 從檔案導入輸入，以 `diff` 比對預期輸出、畫面輸出與報告；練習：[empty_input.txt](empty_input.txt)、[expected_empty.txt](expected_empty.txt)。
- [ ] [**第 67 課：把輸出比對加入測試腳本**](lesson-67.md) — 在既有 `run_tests.sh` 中加入固定輸入與兩次 `diff`，讓測試失敗時不會印出成功訊息。
- [ ] [**第 68 課：測試預期會失敗的輸入**](lesson-68.md) — 以 `101` 分檢查非零結束狀態、`std::cerr` 的錯誤訊息，以及舊報告未被覆寫。測試資料：[invalid_input.txt](invalid_input.txt)、[expected_error.txt](expected_error.txt)。
- [ ] [**第 69 課：用多位學生的固定輸入測試完整報告**](lesson-69.md) — 一筆輸入同時涵蓋同分排序、偶數人中位數、不及格名單與 `0` 人的等第；先手算預期報告，再加入 `run_tests.sh` 第 68 課測試之後。測試資料：[students_input.txt](students_input.txt)、[expected_students.txt](expected_students.txt)。

本章練習從專案根目錄進入 `13-testing/` 後編譯；不需修改學生專題的程式。

`*_input.txt` 與 `expected_*.txt` 是可重複使用的測試資料；`actual_empty.txt`、`actual_students.txt`、`invalid_stdout.txt`、`invalid_stderr.txt`、測試產生的 `report.txt` 與執行檔是執行產物，不需上傳。

[返回總索引](../README.md)
