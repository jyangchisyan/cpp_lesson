set -e
g++ -std=c++17 -Wall -Wextra pass_test.cpp -o pass_test
g++ -std=c++17 -Wall -Wextra score_range_test.cpp -o score_range_test

./pass_test
./score_range_test


g++ -std=c++17 -Wall -Wextra ../12-student-project/student_average.cpp -o student_average_test
./student_average_test < empty_input.txt > actual_empty.txt
diff expected_empty.txt actual_empty.txt
diff expected_empty.txt report.txt

if ./student_average_test < invalid_input.txt > invalid_stdout.txt 2> invalid_stderr.txt; then
    echo "錯誤：無效輸入卻成功"
    exit 1
fi
diff expected_error.txt invalid_stderr.txt
diff expected_empty.txt report.txt


echo "全部測試通過"
