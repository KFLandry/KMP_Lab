param([Parameter(Mandatory=$true)][string]$Serial)
$ErrorActionPreference='Stop'
function Device([string[]]$arguments) { $out = & adb -s $Serial @arguments; if ($LASTEXITCODE) { throw "ADB: $arguments" }; $out }
function Tree { $raw = (Device @('exec-out','uiautomator','dump','/dev/tty')) -join ''; $first=$raw.IndexOf('<?xml'); $last=$raw.LastIndexOf('</hierarchy>'); if($first -lt 0 -or $last -lt 0){throw "Hierarchy unavailable: $raw"}; [xml]$raw.Substring($first,$last-$first+12) }
function Node($xpath) {
    for ($i=0; $i -lt 6; $i++) {
        try { $xml=Tree } catch { Start-Sleep -Milliseconds 300; continue }
        $n=$xml.SelectSingleNode($xpath)
        if ($n) { return $n }
    }
    throw "Missing $xpath"
}
function Touch($xpath) { $n=Node $xpath; $p=[regex]::Matches($n.bounds,'\d+'); $x=[int]( ([int]$p[0].Value+[int]$p[2].Value)/2 ); $y=[int]( ([int]$p[1].Value+[int]$p[3].Value)/2 ); Device @('shell','input','tap',"$x","$y"); Start-Sleep -Milliseconds 400 }
function Hit($label){Touch "//node[@text='$label' or @content-desc='$label']" }
function Snap($name){Device @('shell','screencap','-p','/data/local/tmp/pokequiz-audit.png');Device @('pull','/data/local/tmp/pokequiz-audit.png',(Join-Path $PSScriptRoot ($name+".png")))}

# Android debug build, English locale. Start on Home with the keyboard closed.
Device @('shell','am','start','-S','-n','fr.m2.pokequizz/.MainActivity')
$n=Node "//node[@checkable='true' and (.//node[contains(@text,'silhouette')] or contains(@content-desc,'silhouette') or contains(@text,'silhouette'))]"
"Switch: " + $n.bounds
Snap 'apres-accueil'
Touch "//node[starts-with(@text,'Pok') and contains(@text,'dex')]"
$n=Node "//node[@clickable='true' and .//node[starts-with(@text,'No. ')]]"
"First card: " + ($n.InnerXml -replace '<[^>]+>','')
Snap 'apres-pokedex'
Touch "//node[@clickable='true' and .//node[starts-with(@text,'No. ')]]"
$null=Node "//node[@text='Types']"
Snap 'apres-fiche'
Hit 'Back'
$null=Node "//node[@text='Search']"
Hit 'Back'
Hit '5 questions'
Hit 'Play the quiz'
$n=Node "//node[starts-with(@content-desc,'Mystery Pok')]"
"Question image: " + $n.'content-desc'
Hit 'Hint'
$null=Node "//node[starts-with(@text,'Hint:')]"
Snap 'apres-question'
for ($question=1; $question -le 5; $question++){
    Touch "//node[@class='android.widget.EditText']"
    Device @('shell','input','text','test')
    Device @('shell','input','keyevent','66')
    $null=Node "//node[@text='Wrong answer']"
    if ($question -eq 1){Snap 'apres-reponse'}
    if ($question -lt 5){Hit 'Next question'} else {Hit 'See results'}
}
Touch "//node[@class='android.widget.EditText']"
Device @('shell','input','text','AccessibilityAuditInvalidNickname123456789')
Device @('shell','input','keyevent','66')
$null=Node "//node[contains(@text,'cannot exceed')]"
Snap 'apres-erreur-pseudo'
'OK: home, cards, detail, hint, five verdicts and validation message.'
