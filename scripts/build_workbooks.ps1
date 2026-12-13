param()
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
Add-Type -AssemblyName System.IO.Compression
$root='C:\Users\pushp\OneDrive\Desktop\Open-AI_Project\PROJECT_ATLAS'
function X($s){[System.Security.SecurityElement]::Escape([string]$s)}
function Col([int]$n){$s='';while($n -gt 0){$r=($n-1)%26;$s=[char](65+$r)+$s;$n=[math]::Floor(($n-1)/26)};$s}
function AddText($zip,$path,$content){$e=$zip.CreateEntry($path);$w=[IO.StreamWriter]::new($e.Open(),[Text.UTF8Encoding]::new($false));$w.Write($content);$w.Dispose()}
function SheetXml($table){$b=[Text.StringBuilder]::new();[void]$b.Append('<?xml version="1.0" encoding="UTF-8" standalone="yes"?><worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><sheetData>');$ri=0;foreach($row in $table){$ri++;[void]$b.Append("<row r=`"$ri`">");for($ci=0;$ci -lt $row.Count;$ci++){$ref=(Col ($ci+1))+$ri;$v=$row[$ci];if($null -eq $v){continue};if($v -is [System.Collections.IDictionary] -and $v.Contains('Formula')){[void]$b.Append("<c r=`"$ref`"><f>$(X $v.Formula)</f><v></v></c>")}elseif($v -is [ValueType] -and $v -isnot [bool]){[void]$b.Append("<c r=`"$ref`" t=`"n`"><v>$v</v></c>")}else{[void]$b.Append("<c r=`"$ref`" t=`"inlineStr`"><is><t xml:space=`"preserve`">$(X $v)</t></is></c>")}};[void]$b.Append('</row>')};[void]$b.Append('</sheetData></worksheet>');$b.ToString()}
function NewBook([string]$path,$sheets){$fs=[IO.File]::Open($path,[IO.FileMode]::Create);$zip=[IO.Compression.ZipArchive]::new($fs,[IO.Compression.ZipArchiveMode]::Create,$false);$cnt=$sheets.Count;$types='<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>';for($i=1;$i -le $cnt;$i++){$types+="<Override PartName=`"/xl/worksheets/sheet$i.xml`" ContentType=`"application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml`"/>"};$types+='</Types>';AddText $zip '[Content_Types].xml' $types;AddText $zip '_rels/.rels' '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/></Relationships>';$wb='<?xml version="1.0" encoding="UTF-8" standalone="yes"?><workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets>'; $rels='<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">';for($i=0;$i -lt $cnt;$i++){$ix=$i+1;$wb+="<sheet name=`"$(X $sheets[$i].Name)`" sheetId=`"$ix`" r:id=`"rId$ix`"/>";$rels+="<Relationship Id=`"rId$ix`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet`" Target=`"worksheets/sheet$ix.xml`"/>";AddText $zip "xl/worksheets/sheet$ix.xml" (SheetXml $sheets[$i].Rows)};$wb+='</sheets><calcPr calcMode="auto" fullCalcOnLoad="1"/></workbook>';$rels+='</Relationships>';AddText $zip 'xl/workbook.xml' $wb;AddText $zip 'xl/_rels/workbook.xml.rels' $rels;$zip.Dispose();$fs.Dispose()}
# Opportunity database: weighted score remains a live formula referencing component ratings.
$op=Import-Csv "$root\data\OPPORTUNITY_DATABASE.csv";$head=@($op[0].PSObject.Properties.Name);$rows=@(,$head);$idx=@{};for($i=0;$i -lt $head.Count;$i++){$idx[$head[$i]]=$i};$n=1;foreach($o in $op){$n++;$row=@();foreach($h in $head){$row+= $o.$h};$row[$idx.WeightedScore]=@{Formula="ROUND(N$n/5*25+O$n/5*20+P$n/5*15+Q$n/5*15+R$n/5*10+S$n/5*15,0)"};$rows+=,$row};NewBook "$root\deliverables\OPPORTUNITY_DATABASE.xlsx" @(@{Name='Opportunities';Rows=$rows})
# Competitive matrix; records retain explicit missing complaint/pricing research status.
$cmp=Import-Csv "$root\data\COMPETITOR_INTELLIGENCE.csv" | Where-Object {$_.Opportunity -ne 'Opportunity'};$ch=@($cmp[0].PSObject.Properties.Name);$cr=@(,$ch);foreach($o in $cmp){$cr+=,@($ch|ForEach-Object {$o.$_})};NewBook "$root\deliverables\COMPETITOR_INTELLIGENCE.xlsx" @(@{Name='Comparison';Rows=$cr})
# Source register as a workbook with the original Markdown table content preserved.
$sr=Get-Content "$root\research\SOURCE_REGISTER.md"; $records=@();foreach($line in $sr){if($line -match '^\| (R\d\d) \| (.*?) \| (.*?) \| (.*?) \| (.*?) \|$'){$records+=,[pscustomobject]@{ID=$Matches[1];Sector=$Matches[2];Source=$Matches[3];Observation=$Matches[4];Limitation=$Matches[5]}}};$sh=@(@('ID','Sector','Source','Observation','Limitation'));foreach($o in $records){$sh+=,@($o.ID,$o.Sector,$o.Source,$o.Observation,$o.Limitation)};NewBook "$root\deliverables\SOURCE_AND_RESEARCH_REGISTER.xlsx" @(@{Name='Sources';Rows=$sh})
# Formula-based 36-month operating model for the finance-readiness hypothesis.
$ass=@(
@('Input (assumptions unless noted)','Conservative','Moderate','Aggressive'),
@('Monthly subscription price (INR)',799,999,1499),
@('Gross margin',0.72,0.80,0.84),
@('Monthly customer churn',0.07,0.04,0.03),
@('CAC per new customer (INR)',6500,4000,2800),
@('Fixed operating cost / month (INR)',600000,650000,900000),
@('Initial investment (INR)',3000000,3500000,5000000),
@('Starting customer count',20,40,60),
@('New customers in month 1',20,40,60),
@('Monthly increase in new customers',10,30,75),
@('Opportunity validation status','Not validated','Not validated','Not validated'),
@('Scope','Finance readiness software only; not lending','Finance readiness software only; not lending','Finance readiness software only; not lending')
);$sheets=@(@{Name='Assumptions';Rows=$ass});foreach($pair in @(@('Conservative','B'),@('Moderate','C'),@('Aggressive','D'))){$nm=$pair[0];$col=$pair[1];$pr=@(@('Month','New customers','Ending customers','Revenue (INR)','Gross profit (INR)','Fixed OPEX (INR)','Acquisition cost (INR)','Operating profit (INR)','Cash balance (INR)'));for($m=1;$m -le 36;$m++){$r=$m+1;$prev=$r-1;$newformula="Assumptions!$($col)9+(A$r-1)*Assumptions!$($col)10";$customers=if($m -eq 1){"Assumptions!$($col)8*(1-Assumptions!$($col)4)+B$r"}else{"C$prev*(1-Assumptions!$($col)4)+B$r"};$cash=if($m -eq 1){"Assumptions!$($col)7+H$r"}else{"I$prev+H$r"};$pr+=,@(@{Formula="$m"},@{Formula=$newformula},@{Formula=$customers},@{Formula="C$r*Assumptions!$($col)2"},@{Formula="D$r*Assumptions!$($col)3"},@{Formula="Assumptions!$($col)6"},@{Formula="B$r*Assumptions!$($col)5"},@{Formula="E$r-F$r-G$r"},@{Formula=$cash})};$sheets+=@(@{Name=$nm;Rows=$pr})};$summary=@(@('Scenario','Monthly operating break-even month','Initial investment recovered by month','Year 1 revenue (INR)','Month 36 operating profit (INR)'))
foreach($sc in @(@('Conservative','B'),@('Moderate','C'),@('Aggressive','D'))){$n=$sc[0];$col=$sc[1];$opFormula="IF(COUNTIF($n!H2:H37,`">0`")=0,`"Not within 36 months`",MATCH(TRUE,INDEX($n!H2:H37>0,0),0))";$cashFormula="IF(COUNTIF($n!I2:I37,`">=`"&Assumptions!$($col)7)=0,`"Not within 36 months`",MATCH(TRUE,INDEX($n!I2:I37>=Assumptions!$($col)7,0),0))";$summary+=,@($n,@{Formula=$opFormula},@{Formula=$cashFormula},@{Formula="SUM($n!D2:D13)"},@{Formula="$n!H37"})}
$sheets=@(@{Name='BreakEven';Rows=$summary})+$sheets
NewBook "$root\deliverables\STARTUP_FINANCIAL_MODEL.xlsx" $sheets





