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


    $apiEndpoint = "https://vasu-shell.vercel.app/search"
    $url = "${apiEndpoint}?q=$encodedQuery"
    Write-Host $url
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