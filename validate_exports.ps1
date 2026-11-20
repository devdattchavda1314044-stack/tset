# Validate PNG exports from Figma and copy valid ones into the project.
# PNG numbers are BIG-ENDIAN. Helper: read 4 bytes at offset, convert big-endian.
function Get-BigEndian32([byte[]]$Arr, [int]$Off) {
  $v = ($Arr[$Off] -shl 24) -bor ($Arr[$Off+1] -shl 16) -bor ($Arr[$Off+2] -shl 8) -bor $Arr[$Off+3]
  # -shl can overflow into negative for high bit; normalize
  if ($v -lt 0) { $v += 4294967296 }
  return $v
}

$TmpDir = "C:\Users\Admin\AppData\Local\Temp\figma-bridge"
$Root = "D:\projects\master\main-user-app"

if (-not (Test-Path $TmpDir)) { Write-Output "TMP PATH NOT EXISTS $TmpDir"; exit 1 }
if (-not (Test-Path $Root)) { Write-Output "ROOT NOT EXISTS $Root"; exit 1 }

$Plan = @(
  @{Id="2_123"; Orig="2:123"; Card="bedsheets_decor_dining"; File="product_dinner_plates_2x.png"; ExpW=234; ExpH=64},
  @{Id="2_124"; Orig="2:124"; Card="bedsheets_decor_dining"; File="product_gold_votive_candle_2x.png"; ExpW=120; ExpH=69},
  @{Id="2_125"; Orig="2:125"; Card="bedsheets_decor_dining"; File="product_folded_green_bedding_2x.png"; ExpW=114; ExpH=69},
  @{Id="2_126"; Orig="2:126"; Card="artisanal_gift_boxes"; File="product_perfume_candle_gifts_2x.png"; ExpW=80; ExpH=133},
  @{Id="2_127"; Orig="2:127"; Card="artisanal_gift_boxes"; File="product_happy_diwali_gift_box_2x.png"; ExpW=92; ExpH=133},
  @{Id="2_128"; Orig="2:128"; Card="artisanal_gift_boxes"; File="product_incense_festive_sweets_2x.png"; ExpW=62; ExpH=133},
  @{Id="2_129"; Orig="2:129"; Card="appliances_gadgets"; File="product_black_air_fryer_2x.png"; ExpW=147; ExpH=133},
  @{Id="2_130"; Orig="2:130"; Card="appliances_gadgets"; File="product_blue_jbl_speaker_2x.png"; ExpW=87; ExpH=133},
  @{Id="2_131"; Orig="2:131"; Card="halloween_party"; File="product_halloween_candy_pumpkin_2x.png"; ExpW=130; ExpH=132},
  @{Id="2_132"; Orig="2:132"; Card="halloween_party"; File="product_skeleton_costume_2x.png"; ExpW=104; ExpH=132},
  @{Id="2_15";  Orig="2:15";  Card="bedsheets_decor_dining"; File="card_background_2x.png"; ExpW=234; ExpH=251},
  @{Id="2_17";  Orig="2:17";  Card="artisanal_gift_boxes"; File="card_background_2x.png"; ExpW=234; ExpH=251},
  @{Id="2_19";  Orig="2:19";  Card="appliances_gadgets"; File="card_background_2x.png"; ExpW=234; ExpH=250},
  @{Id="2_21";  Orig="2:21";  Card="halloween_party"; File="card_background_2x.png"; ExpW=234; ExpH=250}
)

$Count = $Plan.Count; $Ok = 0; $Bad = 0; Write-Output "validating $Count files against $TmpDir"

$AllFiles = Get-ChildItem -Path $TmpDir -Filter "*.png" -File

foreach ($P in $Plan) {
  $F = $AllFiles | Where-Object { $_.Name -match ("$($P.Id)-\d{13}\.png$") } | Select-Object -First 1
  $Src = if ($F) { $F.FullName }
  if (-not $Src) { Write-Output "$($P.Orig) MISSING from temp"; $Bad++; continue; }
  $B = [byte[]](Get-Content -Path $Src -Raw -Encoding Byte)
  if ($B.Length -lt 33) { Write-Output "$($P.Orig) TOO_SMALL $($B.Length)"; $Bad++; continue; }
  $SigStr = ($B[0..7] | ForEach-Object { '{0:X2}' -f $_ }) -join '-'
  if ($SigStr -ne '89-50-4E-47-0D-0A-1A-0A') { Write-Output "$($P.Orig) BAD_SIGNATURE ($SigStr)"; $Bad++; continue; }
  $IhdrLen = Get-BigEndian32 $B 8
  $IhdrType = ([System.Text.Encoding]::ASCII.GetString($B[12..15]))
  if ($IhdrType -ne 'IHDR') { Write-Output "$($P.Orig) BAD_CHUNK_TYPE ($IhdrType)"; $Bad++; continue; }
  $Wid = Get-BigEndian32 $B 16
  $Ht  = Get-BigEndian32 $B 20
  $Text = [System.Text.Encoding]::UTF8.GetString($B)
  $HasIdat = $Text.Contains('IDAT')
  $HasIend = $Text.Contains('IEND')
  $Decode = $False
  try { $Img = [System.Drawing.Bitmap]::FromStream((New-Object IO.MemoryStream($B, $False))); $Decode = $True; $Img.Dispose() } catch {}
  $DimOk = ($Wid -eq $P.ExpW) -and ($Ht -eq $P.ExpH)
  $Good = $DimOk -and $HasIdat -and $HasIend -and $Decode
  if ($Good) {
    $Ok++
    $DestDir = Join-Path $Root ("assets\shop\festive\products\" + $P.Card)
    if (-not (Test-Path $DestDir)) { New-Item -ItemType Directory -Path $DestDir | Out-Null }
    $Dest = Join-Path $DestDir $P.File
    Copy-Item -Path $Src -Destination $Dest -Force
    Write-Output "$($P.Orig) OK size=$Wid x $Ht -> $Dest"
  } else {
    $Bad++
    Write-Output "$($P.Orig) CHECK size=$Wid x $Ht exp=$($P.ExpW)x$($P.ExpH) idat=$HasIdat iend=$HasIend decode=$Decode"
  }
}
Write-Output "SUMMARY ok=$Ok bad=$Bad of $Count"
