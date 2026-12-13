$ErrorActionPreference='Stop'
$r='C:\Users\pushp\OneDrive\Desktop\Open-AI_Project\PROJECT_ATLAS'
function PdfEscape([string]$s) { $s=$s.Replace('\','\\').Replace('(','\(').Replace(')','\)'); return $s }
function MakePdf([string]$inputPath,[string]$outputPath) {
  $plain=[Collections.Generic.List[string]]::new()
  foreach($line0 in (Get-Content -LiteralPath $inputPath)) {
    $line=$line0 -replace '^#{1,6}\s*',''
    $line=$line -replace '^\|',' '
    $line=$line -replace '\|','  /  '
    $line=$line -replace '^[-*]\s+','-  '
    $line=$line -replace '\*\*',''
    $line=$line -replace '\[([^\]]+)\]\(([^)]+)\)','$1 <$2>'
    $line=[regex]::Replace($line,'[^\x20-\x7E]','')
    if($line.Length -eq 0){$plain.Add('')} else { while($line.Length -gt 100){$cut=$line.LastIndexOf(' ',100);if($cut -lt 1){$cut=100};$plain.Add($line.Substring(0,$cut));$line=$line.Substring($cut).TrimStart()};$plain.Add($line) }
  }
  $pages=@();for($i=0;$i -lt $plain.Count;$i+=46){$pages+=,@($plain | Select-Object -Skip $i -First 46)}
  if($pages.Count -eq 0){$pages+=,@('')}
  $objs=[Collections.Generic.List[string]]::new()
  $objs.Add('<< /Type /Catalog /Pages 2 0 R >>')
  $kids=@();for($i=0;$i -lt $pages.Count;$i++){$kids+="$(4+2*$i) 0 R"}
  $objs.Add("<< /Type /Pages /Kids [$($kids -join ' ')] /Count $($pages.Count) >>")
  $objs.Add('<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>')
  for($i=0;$i -lt $pages.Count;$i++) {
    $pageObj=4+2*$i;$streamObj=$pageObj+1
    $commands="BT`n/F1 9 Tf`n50 750 Td`n12 TL`n"
    foreach($txt in $pages[$i]){$commands+='('+ (PdfEscape ([string]$txt)) + ") Tj`nT*`n"}
    $commands+="ET`nBT /F1 8 Tf 500 24 Td (Page $($i+1) of $($pages.Count)) Tj ET"
    $len=[Text.Encoding]::ASCII.GetByteCount($commands)
    $objs.Add("<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Resources << /Font << /F1 3 0 R >> >> /Contents $streamObj 0 R >>")
    $objs.Add("<< /Length $len >>`nstream`n$commands`nendstream")
  }
  $pdf="%PDF-1.4`n";$offsets=@(0)
  for($i=0;$i -lt $objs.Count;$i++){$offsets+=[Text.Encoding]::ASCII.GetByteCount($pdf);$pdf+="$($i+1) 0 obj`n$($objs[$i])`nendobj`n"}
  $xref=[Text.Encoding]::ASCII.GetByteCount($pdf);$pdf+="xref`n0 $($objs.Count+1)`n0000000000 65535 f `n"
  for($i=1;$i -lt $offsets.Count;$i++){$pdf+=$offsets[$i].ToString('0000000000')+" 00000 n `n"}
  $pdf+="trailer`n<< /Size $($objs.Count+1) /Root 1 0 R >>`nstartxref`n$xref`n%%EOF"
  [IO.File]::WriteAllBytes($outputPath,[Text.Encoding]::ASCII.GetBytes($pdf))
}
MakePdf "$r\deliverables\PROJECT_ATLAS_EXECUTIVE_REPORT.md" "$r\deliverables\PROJECT_ATLAS_EXECUTIVE_REPORT.pdf"
MakePdf "$r\deliverables\STARTUP_LAUNCH_ROADMAP.md" "$r\deliverables\STARTUP_LAUNCH_ROADMAP.pdf"
Get-ChildItem "$r\deliverables" -Filter *.pdf | Select-Object Name,Length
