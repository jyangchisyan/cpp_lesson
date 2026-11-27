# 第 66 課：用固定輸入比對程式輸出

[返回本類索引](README.md)

## 這課要學什麼

前幾課用 `assert` 測試小函式；現在要測試**整支學生專題程式**。不改它的原始碼，而是給它固定輸入，將實際輸出與事先寫好的預期輸出比較。這種從外部檢查行為的做法，可視為簡單的黑箱測試。

## 5 分鐘重點

### 1. 準備固定輸入與預期結果

先挑最容易核對的情況：**零位學生**。在 `13-testing/` 建立兩個純文字檔：

- `empty_input.txt`：內容只有 `0`，結尾換行。
- `expected_empty.txt`：內容只有 `沒有學生`，結尾換行。

學生專題對零位學生應只輸出「沒有學生」。先寫好預期檔，才不會看見程式目前輸出什麼，就把那個結果誤當成正確答案。

### 2. 用 `<` 與 `>` 導向資料

先在 `13-testing/` 編譯學生專題的來源檔：

```sh
g++ -std=c++17 -Wall -Wextra ../12-student-project/student_average.cpp -o student_average_test
./student_average_test < empty_input.txt > actual_empty.txt
```

`< empty_input.txt` 表示從檔案讀取原本由鍵盤輸入的資料；`> actual_empty.txt` 表示把原本顯示在畫面的正常輸出寫進檔案。這兩個符號是 shell 的功能，不是 C++ 語法。此處的 `report.txt` 會產生在**執行時所在的 `13-testing/`**，不會覆寫 `12-student-project/report.txt`。

### 3. 用 `diff` 比較

```sh
diff expected_empty.txt actual_empty.txt
diff expected_empty.txt report.txt
```

內容完全相同時，`diff` 通常**不印任何文字**，且回傳成功狀態；不同時會指出差異。換行、空格都算內容的一部分，因此預期檔也應有最後一個換行。第二個 `diff` 同時確認報告檔與預期結果一致。

## 一道練習

在 `13-testing/` 自行建立上述兩個文字檔，從專案根目錄執行：

```sh
cd 13-testing
g++ -std=c++17 -Wall -Wextra ../12-student-project/student_average.cpp -o student_average_test
./student_average_test < empty_input.txt > actual_empty.txt
diff expected_empty.txt actual_empty.txt
diff expected_empty.txt report.txt
```

兩次 `diff` 都沒有差異時，測試通過。接著暫時把預期檔改成其他文字，再執行一次 `diff`，觀察它如何指出不一致；最後把預期檔改回「沒有學生」。不要修改 [學生專題程式](../12-student-project/student_average.cpp) 來迎合錯誤的預期檔。
