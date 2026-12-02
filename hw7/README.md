# Linear System — Homework 7

題目來源為 `linearsys_hw7.pdf`。原題 Exercise 4 後的三狀態系統沒有標示題號，主檔保留原順序，並提供獨立作答區。

用 TeXstudio 開啟 `linearSsytem_hw7.tex`，在各 Solution 下撰寫解答。以 XeLaTeX 為預設編譯器，按 F5 編譯並預覽。未指定輸出目錄時，PDF 會出現在主檔旁。

在 hw7 資料夾開啟 PowerShell，執行下列指令即可產生 `build/linearSsytem_hw7.pdf`。

```powershell
New-Item -ItemType Directory -Force build | Out-Null
foreach ($pass in 1..2) {
    xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build linearSsytem_hw7.tex
    if ($LASTEXITCODE -ne 0) { throw "第 $pass 次編譯失敗" }
}
```
