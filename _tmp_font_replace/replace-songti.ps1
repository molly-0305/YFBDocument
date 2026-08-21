param(
  [string]$InputDir = "C:\Users\Molly\Desktop\字体更改",
  [string]$OutputDir = "C:\Users\Molly\Desktop\字体更改\微软雅黑输出",
  [string]$FilterName = "",
  [string]$InputFile = ""
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Add-Type -AssemblyName System.Runtime.WindowsRuntime
Add-Type -AssemblyName System.Drawing

$code = Get-Content -Raw -Encoding UTF8 "E:\Myproject\yfbdocument-v3\_tmp_font_replace\FontReplace.cs"
try { Add-Type -TypeDefinition $code -ReferencedAssemblies System.Drawing } catch {
  if ($_.Exception.Message -notmatch "already exists") { throw }
}

$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object {
    $_.Name -eq "AsTask" -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq "IAsyncOperation``1"
})[0]

function Await($WinRtTask, $ResultType) {
    $asTask = $asTaskGeneric.MakeGenericMethod($ResultType)
    $netTask = $asTask.Invoke($null, @($WinRtTask))
    $netTask.Wait(-1) | Out-Null
    $netTask.Result
}

$null = [Windows.Storage.StorageFile,Windows.Storage,ContentType=WindowsRuntime]
$null = [Windows.Globalization.Language,Windows.Globalization,ContentType=WindowsRuntime]
$null = [Windows.Media.Ocr.OcrEngine,Windows.Foundation,ContentType=WindowsRuntime]
$null = [Windows.Foundation.IAsyncOperation`1,Windows.Foundation,ContentType=WindowsRuntime]
$null = [Windows.Graphics.Imaging.SoftwareBitmap,Windows.Graphics,ContentType=WindowsRuntime]
$null = [Windows.Storage.Streams.RandomAccessStream,Windows.Storage.Streams,ContentType=WindowsRuntime]
$ocrEngine = [Windows.Media.Ocr.OcrEngine]::TryCreateFromUserProfileLanguages()
$phraseFile = "E:\Myproject\yfbdocument-v3\_tmp_font_replace\phrases.json"
$phraseMap = Get-Content -Raw -Encoding UTF8 $phraseFile | ConvertFrom-Json

function Get-Threshold([string]$ocr, [string]$phrase) {
    $na = [FontReplaceHelper]::Normalize($ocr)
    $nb = [FontReplaceHelper]::Normalize($phrase)
    $minLen = [Math]::Min($na.Length, $nb.Length)
    if ($minLen -le 2) { return 0.99 }
    if ($minLen -le 4) { return 0.82 }
    return 0.68
}

function Get-OcrLines([string]$path) {
    $file = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($path)) ([Windows.Storage.StorageFile])
    $stream = Await ($file.OpenAsync([Windows.Storage.FileAccessMode]::Read)) ([Windows.Storage.Streams.IRandomAccessStream])
    $decoder = Await ([Windows.Graphics.Imaging.BitmapDecoder]::CreateAsync($stream)) ([Windows.Graphics.Imaging.BitmapDecoder])
    $bitmap = Await ($decoder.GetSoftwareBitmapAsync()) ([Windows.Graphics.Imaging.SoftwareBitmap])
    $result = Await ($ocrEngine.RecognizeAsync($bitmap)) ([Windows.Media.Ocr.OcrResult])
    $lines = @()
    foreach ($line in $result.Lines) {
        $words = @($line.Words)
        if ($words.Count -eq 0) { continue }
        $xs = @($words | ForEach-Object { $_.BoundingRect.X })
        $ys = @($words | ForEach-Object { $_.BoundingRect.Y })
        $rs = @($words | ForEach-Object { $_.BoundingRect.X + $_.BoundingRect.Width })
        $bs = @($words | ForEach-Object { $_.BoundingRect.Y + $_.BoundingRect.Height })
        $x = ($xs | Measure-Object -Minimum).Minimum
        $y = ($ys | Measure-Object -Minimum).Minimum
        $r = ($rs | Measure-Object -Maximum).Maximum
        $b = ($bs | Measure-Object -Maximum).Maximum
        $text = ($words | ForEach-Object { $_.Text }) -join " "
        $text = [regex]::Replace($text, '(?<=[\u4e00-\u9fff])\s+(?=[\u4e00-\u9fff])', '')
        $lines += [PSCustomObject]@{
            Text = $text
            X = [int]$x; Y = [int]$y
            W = [int]($r - $x); H = [int]($b - $y)
        }
    }
    return $lines
}

function Test-LikelyGraphic($line, $imgW, $imgH) {
    $t = $line.Text
    $compact = $t -replace "\s",""
    if ($compact.Length -eq 0) { return $true }
    # huge box with 1-2 chars: icon / robot / logo mark
    $areaRatio = ($line.W * $line.H) / ($imgW * $imgH)
    if ($compact.Length -le 2 -and $areaRatio -gt 0.04) { return $true }
    if ($compact.Length -le 2 -and ($line.W -gt 180 -or $line.H -gt 180)) { return $true }
    # very flat noise
    if ($line.H -lt 10 -and $compact -notmatch "·") { return $true }
    # lone 0/O from circular logos
    if ($compact -match '^[0Oo〇○一—\-]$' -and ($line.W -gt 40 -or $line.H -gt 40)) { return $true }
    return $false
}

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
if ($InputFile) {
    $files = @(Get-Item -LiteralPath $InputFile)
} else {
    $files = Get-ChildItem -LiteralPath $InputDir -File | Where-Object { $_.Extension -match '\.(png|jpg|jpeg)$' }
    if ($FilterName) {
        $files = $files | Where-Object { $_.Name -like $FilterName }
    }
}

foreach ($f in $files) {
    Write-Host "`n==== $($f.Name) ===="
    $lines = @(Get-OcrLines $f.FullName)
    $bmp = [System.Drawing.Bitmap]::FromFile($f.FullName)
    $work = New-Object System.Drawing.Bitmap $bmp.Width, $bmp.Height, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $g0 = [System.Drawing.Graphics]::FromImage($work)
    $g0.DrawImage($bmp, 0, 0, $bmp.Width, $bmp.Height)
    $g0.Dispose()
    $bmp.Dispose()

    $kept = @()
    foreach ($line in $lines) {
        if (Test-LikelyGraphic $line $work.Width $work.Height) {
            Write-Host ("  skip graphic: {0}" -f $line.Text)
            continue
        }
        $kept += $line
        Write-Host ("  keep [{0},{1} {2}x{3}] {4}" -f $line.X, $line.Y, $line.W, $line.H, $line.Text)
    }

    $phraseList = @()
    $key = $f.Name
    $prop = $phraseMap.PSObject.Properties[$key]
    if ($prop) { $phraseList = @($prop.Value) }

    $matched = @()
    if ($phraseList.Count -gt 0 -and $kept.Count -gt 0) {
        $pairs = @()
        for ($i = 0; $i -lt $kept.Count; $i++) {
            for ($j = 0; $j -lt $phraseList.Count; $j++) {
                $sc = [FontReplaceHelper]::Similarity($kept[$i].Text, [string]$phraseList[$j])
                $th = Get-Threshold $kept[$i].Text ([string]$phraseList[$j])
                if ($sc -ge $th) {
                    $pairs += [PSCustomObject]@{ Line = $i; Phrase = $j; Score = $sc }
                }
            }
        }
        $usedLine = @{}
        $usedPhrase = @{}
        foreach ($p in ($pairs | Sort-Object Score -Descending)) {
            if ($usedLine.ContainsKey($p.Line) -or $usedPhrase.ContainsKey($p.Phrase)) { continue }
            $usedLine[$p.Line] = $true
            $usedPhrase[$p.Phrase] = $true
            $lineObj = $kept[$p.Line]
            $correct = [string]$phraseList[$p.Phrase]
            Write-Host ("  match {0:N2}: '{1}' => '{2}'" -f $p.Score, $lineObj.Text, $correct)
            $matched += [PSCustomObject]@{
                Text = $correct
                X = $lineObj.X; Y = $lineObj.Y; W = $lineObj.W; H = $lineObj.H
            }
        }
    }
    if ($matched.Count -eq 0) {
        Write-Host "  no phrase match, skip redraw"
        $work.Dispose()
        Copy-Item -LiteralPath $f.FullName -Destination (Join-Path $OutputDir $f.Name) -Force
        continue
    }
    $kept = $matched

    # erase first, then draw, so later draws are not erased
    $jobs = @()
    foreach ($line in $kept) {
        $padX = [int][Math]::Max(4, $line.W * 0.04)
        $padY = [int][Math]::Max(4, $line.H * 0.28)
        $rect = New-Object System.Drawing.Rectangle ($line.X - $padX), ($line.Y - $padY), ($line.W + 2*$padX), ($line.H + 2*$padY)
        $bg = [System.Drawing.Color]::Empty
        $fg = [System.Drawing.Color]::Empty
        [FontReplaceHelper]::SampleRegion($work, $rect, [ref]$bg, [ref]$fg)
        $jobs += [PSCustomObject]@{ Rect = $rect; Text = $line.Text; Bg = $bg; Fg = $fg; H = $line.H }
        [FontReplaceHelper]::EraseForeground($work, $rect, $bg, $fg)
    }
    foreach ($job in $jobs) {
        [FontReplaceHelper]::DrawYaHei($work, $job.Text, $job.Rect, $job.Fg, ($job.H -ge 26))
    }

    $outPath = Join-Path $OutputDir $f.Name
    $ext = $f.Extension.ToLower()
    if ($ext -eq ".jpg" -or $ext -eq ".jpeg") {
        $jpgCodec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq "image/jpeg" }
        $enc = New-Object System.Drawing.Imaging.EncoderParameters 1
        $enc.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), 95L
        $work.Save($outPath, $jpgCodec, $enc)
    } else {
        $work.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)
    }
    $work.Dispose()
    Write-Host "saved $outPath"
}

Write-Host "`nDONE"
