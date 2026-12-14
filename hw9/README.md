# Linear System — Homework 9

- 原題 `linearsys_hw9.pdf`，共 10 題。開啟 `linearSsytem_hw9.tex`，與 hw9-eig.inc、hw9-states.pdf 和 hw9-zoh.pdf 放在同一資料夾即可編譯。完整作業在 build/linearSsytem_hw9.pdf。
- 原稿 `linearsys_w13_note.pdf`，打字版為 `week13_notes/linearsys_w13_note_typeset.tex`。藍字為補充或勘誤。
- 在 TeXstudio 開啟要編輯的 .tex，確認預設編譯器為 XeLaTeX，按 F5 編譯預覽。頁數變動後再按一次。未指定輸出資料夾時 PDF 在主檔旁。

## MATLAB 驗證

在 hw9 執行 hw9_checks.m 可重做第 1、3、9、10 題驗證，並更新第 9 題的 hw9-states.pdf 和第 10 題的 hw9-zoh.pdf。TeXstudio 編譯時不會啟動 MATLAB。

## PowerShell

在 hw9 執行以下指令。每份 PDF 會放在各自主檔旁的 build 子資料夾，檔名與主檔相同。

```powershell
foreach ($file in 'linearSsytem_hw9.tex','week13_notes/linearsys_w13_note_typeset.tex') {
    $source = Get-Item -LiteralPath $file
    Push-Location $source.DirectoryName
    try {
        New-Item -ItemType Directory -Force build | Out-Null
        foreach ($pass in 1,2) {
            xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build $source.Name
            if ($LASTEXITCODE -ne 0) { throw "編譯失敗 $file" }
        }
    } finally { Pop-Location }
}
```
快速編譯兩份文件可直接執行 `build-xelatex.cmd`。此指令使用 MiKTeX XeLaTeX，略過 latexmk 並關閉本次編譯的套件自動安裝。


