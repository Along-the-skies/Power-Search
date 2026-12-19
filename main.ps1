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
    $encodedQuery = [uri]::EscapeDataString($Query)
    $client = [System.Net.Http.HttpClient]::new()

    $apiEndpoint = "https://YOUR-VERCEL-DOMAIN.vercel.app/search"
    $url = "${apiEndpoint}?q=$encodedQuery"

    try{
        $requestTask = $client.GetAsync($url)
        
        $frames = @(".","..","...")
        $frameIndex = 0

        while (-not $requestTask.IsCompleted) {
            Write-Host "`rSearching$($frames[$frameIndex])   " -NoNewline
            Start-Sleep -Milliseconds 300
            $frameIndex = ($frameIndex + 1) % $frames.Count
        }

        Write-Host "`r                    `r" -NoNewline

        $httpResponse = $requestTask.GetAwaiter().GetResult()
        $null = $httpResponse.EnsureSuccessStatusCode()

        $responseJson = $httpResponse.Content.ReadAsStringAsync().GetAwaiter().GetResult()

        $response = $responseJson | ConvertFrom-Json

        Show-Results $response.results
    }
    catch {
        Write-Host "Search request failed: $($_.Exception.Message)"
    }
    finally {
        $client.Dispose()
    }
}

function Show-Results($Results) {
    $counter = 1
    $seenUrls = @()
    $displayResults = @()

    if ($Results.Count -eq 0){
        Write-Host "No Results found."
        return
    } 
    foreach ($result in $Results) {
        
        $normalizedUrl = $result.url.TrimEnd("/")
        if ($normalizedUrl -in $seenUrls) {
            continue
        }
        $seenUrls += $normalizedUrl
        $displayResults += $result

        Write-Host "[$counter] $($result.title)"
        Write-Host $result.url
        Write-Host ""
        $summary = $result.summary
        if ($summary.Length -gt 300) {
            $summary = $summary.Substring(0,300) + "..."
        }
        Write-Host $summary
        Write-Host "------------------------------------------------------"
        $counter += 1
    
    }

    if ($displayResults.Count -eq 0) {
        Write-Host "No unique results found."
        return
    }
    $selection = Read-Host "Enter Result Number to open (0 to skip)"

    [int]$selectedNumber = 0
    $isValid = [int]::TryParse($selection,[ref]$selectedNumber)
    if (-not $isValid) {
        Write-Host "Invalid input. Please enter a number."
        return
    }

    if ($selectedNumber -lt 0 -or $selectedNumber -gt $displayResults.Count) {
        Write-Host "Result number out of range."
        return
    }

    if ($selectedNumber -eq 0) {
        Write-Host "Returning to Search ..."
        return
    }

    $selectedResult = $displayResults[$selectedNumber - 1]
    Write-Host "Opening: $($selectedResult.title)"
    Start-Process $selectedResult.url
}

Show-Banner

while ($true){
    Write-Host "================================================="
    Write-Host ""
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