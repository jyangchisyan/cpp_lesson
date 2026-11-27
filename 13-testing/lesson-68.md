# 第 68 課：測試預期會失敗的輸入

[返回本類索引](README.md)

## 這課要學什麼

第 66、67 課測試「輸入正確時，輸出應正確」。但好的測試還要確認：**輸入不合法時，程式確實拒絕它**，並且不覆寫舊報告。這次用學生分數 `101` 作為測試資料。

## 5 分鐘重點

### 1. 錯誤訊息與正常輸出是兩條路

學生專題的 `std::cout` 是正常輸出；`std::cerr` 是錯誤輸出。`>` 只接住正常輸出，`2>` 才會接住錯誤輸出：

```sh
./student_average_test < invalid_input.txt > invalid_stdout.txt 2> invalid_stderr.txt
```

在 `13-testing/` 準備兩個固定文字檔：`invalid_input.txt` 內容為 `1 Amy 101`（結尾換行），`expected_error.txt` 內容為 `輸入錯誤`（結尾換行）。`invalid_stdout.txt`、`invalid_stderr.txt` 則由每次測試重新產生；**不要**用實際輸出覆寫預期檔。

### 2. 預期失敗，不等於測試失敗

這個輸入應讓學生專題以**非零狀態**結束。可是第 65 課的腳本有 `set -e`；若直接把上述指令放在一般位置，腳本會立刻停止，沒機會檢查錯誤訊息。將指令放在 `if` 條件內，就能把「程式竟然成功」視為真正的測試失敗：

```sh
if ./student_average_test < invalid_input.txt > invalid_stdout.txt 2> invalid_stderr.txt; then
    echo "錯誤：無效輸入卻成功"
    exit 1
fi
```

若程式正確拒絕 `101`，`if` 的條件為假，腳本繼續；若程式錯誤地回傳成功，才會進入 `then`，以 `exit 1` 讓測試腳本失敗。

### 3. 檢查錯誤內容與舊報告

在第 67 課的零位學生測試之後，`13-testing/report.txt` 應是「沒有學生」。無效輸入在開報告檔之前就被拒絕，所以報告**應保持不變**。把以下兩個比較接在上面的 `fi` 後：

```sh
diff expected_error.txt invalid_stderr.txt
diff expected_empty.txt report.txt
```

兩次比對皆相同，才代表錯誤訊息正確、舊報告也沒被覆寫。

## 一道練習

建立 `invalid_input.txt` 和 `expected_error.txt`，在 [run_tests.sh](run_tests.sh) **最後的成功訊息之前**加入「預期失敗的 `if`」及兩次 `diff`。從專案根目錄執行 `cd 13-testing`，再執行 `sh run_tests.sh`。正常情況下仍應看到最後的「全部測試通過」，因為這次的**預期結果就是程式拒絕輸入**。

提示：先確認第 67 課的零位學生測試位於前面，已建立可供比較的 `report.txt`。若 `expected_error.txt` 少了結尾換行，`diff` 也會判斷內容不同。
