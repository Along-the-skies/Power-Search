$json = '{
    "query": "Raspberry Pi",
    "status": "success",
    "results": [
        {
            "title": "Raspberry---Pi",
            "url": "https://example.com",
            "summary": "A small computer"
        }
    ]
}'

$data = $json | ConvertFrom-Json
$data.query
foreach ($result in $data.results) {
    Write-Host $result.title
    Write-Host $result.url
}


$appName = "VASU SHELL CLIENT"
$creator = "Vasudev"
$version = "0.1.0"

function Show-Banner {
    Write-Host "============================================="
    Write-Host "               $appName                      "
    Write-Host "============================================="
    Write-Host "Creator: $creator"
    Write-Host "Version: $version"
    Write-Host ""
    Write-Host ""
    Write-Host "Welcome to Vasu Shell Client"
}

function Process-Search($Query) {
    Write-Host "You Searched for $Query"
}

Show-Banner

while ($true){
    $search = Read-Host "What do you want to search?"
    $search = $search.Trim()
    if ($search -eq ""){
        Write-Error "Can't Search Emptiness"
    }
    elseif ($search -eq "exit") {
        Write-Host "Exiting..."
        break
    }
    else {
        Process-Search($search)
    }
}