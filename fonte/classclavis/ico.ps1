# Reduz o favicon-256.png para 16/32/48 px e monta o favicon.ico (entradas PNG).
param([string]$Dir = "$PSScriptRoot\..\entrega\png", [string]$Out = "$PSScriptRoot\..\entrega\favicon.ico")
Add-Type -AssemblyName System.Drawing
$src = [System.Drawing.Bitmap]::new((Join-Path $Dir 'favicon-256.png'))
$sizes = 16, 32, 48
$blobs = @()
foreach ($s in $sizes) {
  $bmp = [System.Drawing.Bitmap]::new($s, $s, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'; $g.SmoothingMode = 'HighQuality'
  $g.DrawImage($src, 0, 0, $s, $s); $g.Dispose()
  $path = Join-Path $Dir "favicon-$s.png"
  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose()
  $blobs += ,[System.IO.File]::ReadAllBytes($path)
}
$src.Dispose()
$ms = [System.IO.MemoryStream]::new(); $w = [System.IO.BinaryWriter]::new($ms)
$w.Write([UInt16]0); $w.Write([UInt16]1); $w.Write([UInt16]$sizes.Count)
$offset = 6 + 16 * $sizes.Count
for ($i = 0; $i -lt $sizes.Count; $i++) {
  $w.Write([byte]$sizes[$i]); $w.Write([byte]$sizes[$i]); $w.Write([byte]0); $w.Write([byte]0)
  $w.Write([UInt16]1); $w.Write([UInt16]32); $w.Write([UInt32]$blobs[$i].Length); $w.Write([UInt32]$offset)
  $offset += $blobs[$i].Length
}
foreach ($b in $blobs) { $w.Write($b) }
[System.IO.File]::WriteAllBytes($Out, $ms.ToArray())
"favicon.ico: $((Get-Item $Out).Length) bytes, tamanhos $($sizes -join ', ')"
