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

function Invoke-Search($Query) {
    Write-Host "Searching the web for: $Query"
    $encodedQuery = [uri]::EscapeDataString($Query)


    $apiEndpoint = "http://127.0.0.1:8000/search"
    $url = "${apiEndpoint}?q=$encodedQuery"
    $response = Invoke-RestMethod -Uri $url -Method Get

    Write-Host $response.query
    Write-Host $response.status
    Write-Host $response.results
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
        Invoke-Search $search
    }
}