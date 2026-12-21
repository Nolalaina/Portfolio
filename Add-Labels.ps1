add-type -AssemblyName System.Drawing
for ($i = 1; $i -le 7; $i++) {
    $bmp = New-Object System.Drawing.Bitmap (400, 250)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.Clear([System.Drawing.Color]::White)
    $brush = [System.Drawing.Brushes]::Black
    $font = [System.Drawing.Font]::New('Arial', 12, [System.Drawing.FontStyle]::Bold)
    $g.DrawString("$i/7", $font, $brush, 10, 10)
    $path = "D:\Licence3\Stage\SE20240252\Portfolio\images\agrotrace-$i.jpg"
    $bmp.Save($path)
    $bmp.Dispose()
    Write-Host "Created agrotrace-$i.jpg"
}