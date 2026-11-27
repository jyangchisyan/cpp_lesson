# 第 67 課：把輸出比對加入測試腳本

[返回本類索引](README.md)

## 這課要學什麼

第 65 課的 [run_tests.sh](run_tests.sh) 能重跑兩份 `assert` 測試；第 66 課則用 [empty_input.txt](empty_input.txt) 和 [expected_empty.txt](expected_empty.txt) 手動檢查學生專題。這一課把兩種測試串在一起，讓你每次只執行一個指令。

## 5 分鐘重點

### 1. `diff` 的結果也有成功或失敗

`diff expected_empty.txt actual_empty.txt` 在內容相同時回傳成功狀態，通常不印文字；內容不同時顯示差異，並回傳非零狀態。第 65 課的腳本開頭已有 `set -e`，因此這種逐行執行的腳本碰到失敗的 `diff` 就會停止，不該印出最後的「全部測試通過」。

### 2. 預期檔不能由程式產生

腳本每次可以重新產生 `actual_empty.txt` 和 `report.txt`，但**不要覆寫 `expected_empty.txt`**。預期檔是你事先確認過的正確答案；若用當次的實際輸出覆蓋它，就算程式出錯，兩個檔案仍可能相同，測試便失去意義。

### 3. 將新步驟放在成功訊息之前

在 `run_tests.sh` 既有的兩份測試之後、最後的 `echo "全部測試通過"` **之前**，加入編譯學生專題、固定輸入與兩次比對：

```sh
g++ -std=c++17 -Wall -Wextra ../12-student-project/student_average.cpp -o student_average_test
./student_average_test < empty_input.txt > actual_empty.txt
diff expected_empty.txt actual_empty.txt
diff expected_empty.txt report.txt
```

腳本要從 `13-testing/` 執行，這些相對路徑才會指到正確檔案；`report.txt` 也只會寫在測試資料夾，不會覆寫學生專題資料夾的報告。

## 一道練習

修改 [run_tests.sh](run_tests.sh)，保留原本兩份 `assert` 測試，新增上述四個步驟。從專案根目錄執行：

```sh
cd 13-testing
sh run_tests.sh
```

正常情況應依序看到「測試通過」、「邊界測試通過」、「全部測試通過」；兩個 `diff` 沒有輸出是**比對成功**。再暫時把 `expected_empty.txt` 改成其他文字，重跑腳本：`diff` 應指出差異，最後的「全部測試通過」**不應出現**。觀察後記得把預期檔恢復為「沒有學生」並保留結尾換行。
