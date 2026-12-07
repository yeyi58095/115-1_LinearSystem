# Linear System — Homework 8

- 題目來源為 [linearsys_hw8.pdf](linearsys_hw8.pdf)，共 7 題，原題標示截止日為 12 月 11 日（星期五）。
- LaTeX 主檔為 [linearSsytem_hw8.tex](linearSsytem_hw8.tex)，各題的 `Solution` 區留白。
- 第 2 題三式的左側皆為 `\dot{x}_1`。第 5 題的文字同時提到可觀測性與可控制性。主檔依原題保留這兩處。

## PowerShell 編譯

從 `LinearSystem` 專案根目錄執行下列指令。若已在 `hw8`，可略過第一行。

```powershell
Set-Location -LiteralPath 'hw8'
$texFile = 'linearSsytem_hw8.tex'
New-Item -ItemType Directory -Force build | Out-Null
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build $texFile
if ($LASTEXITCODE -ne 0) { throw '第一次編譯失敗' }
xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build $texFile
if ($LASTEXITCODE -ne 0) { throw '第二次編譯失敗' }
```

PDF 輸出在 `build/linearSsytem_hw8.pdf`。第二次編譯會更新頁尾總頁數。

## TeXstudio 預覽

開啟 `linearSsytem_hw8.tex`，在「選項 → 設定 TeXstudio → 建置」將預設編譯器設為 XeLaTeX，按 `F5` 編譯並預覽。若頁數有變動，再按一次 `F5`。未指定輸出目錄時，TeXstudio 會將 `linearSsytem_hw8.pdf` 產生在主檔旁。
