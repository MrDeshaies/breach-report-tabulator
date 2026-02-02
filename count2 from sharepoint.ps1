# Folder with JSON files -- in Privacy Ops \ Breaches \ test - weekly breaches (mapped using the sync button)
$folder = 'C:\Users\bdeshaie\Treasury Board of Canada Secretariat Secrétariat du Conseil du Trésor du Canada\OCIO Data and Digital Policy Sector (DDP) - BDPI Secteur de la Politique sur les données et le numérique (SPDN) - test - weekly breaches'


# Gather JSON files
$files = Get-ChildItem -LiteralPath $folder -Filter *.json -File -ErrorAction Stop

# CSV-like header
Write-Output 'FileName,Institution,Individuals'

$total = 0

foreach ($file in $files) {
    try {
        $json = Get-Content -LiteralPath $file.FullName -Raw | ConvertFrom-Json
        $inst = '' + $json.institution
        $inds = 0
        if ($null -ne $json.individuals) { $inds = [int]$json.individuals }
    }
    catch {
        # If a file can't be parsed, mark it and count 0 for safety
        $inst = 'PARSE_ERROR'
        $inds = 0
    }

    # Emit a simple CSV row (quote fields; escape any quotes)
    $nameEsc = $file.Name.Replace('"','""')
    $instEsc = $inst.Replace('"','""')
    Write-Output ("`"{0}`",`"{1}`",{2}" -f $nameEsc, $instEsc, $inds)

    $total += $inds
}

Write-Output ''
Write-Output ("Total number of individuals: {0}" -f $total)


Write-Host "`nPress <Enter> key to exit..."
Read-Host | Out-Null
