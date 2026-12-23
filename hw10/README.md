# Linear System — Homework 10

題目來源為 [linearsys_hw10.pdf](linearsys_hw10.pdf)。開啟 [linearSsytem_hw10.tex](linearSsytem_hw10.tex)，在各題 Solution 的註解處作答，並視需要縮減或移除下方的 `\vspace`。

## TeXstudio

開啟主檔，確認預設編譯器為 XeLaTeX，按 F5 編譯並預覽。頁數變動後再按一次 F5 更新總頁數。未指定輸出目錄時，PDF 位於主檔旁的 `linearSsytem_hw10.pdf`。

## PowerShell

在 `hw10` 目錄執行下列指令，輸出為 [build/linearSsytem_hw10.pdf](build/linearSsytem_hw10.pdf)。

```powershell
New-Item -ItemType Directory -Force build | Out-Null
foreach ($pass in 1..2) {
    xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build linearSsytem_hw10.tex
    if ($LASTEXITCODE -ne 0) { throw "第 $pass 次編譯失敗" }
}
```
