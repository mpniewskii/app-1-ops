$ErrorActionPreference = 'Stop'
$appid = 620
$url = "https://store.steampowered.com/api/appdetails?appids=620&cc=pl"
$json = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

Write-Output "Game ID: $appid"
Write-Output "Game name: $($json.'620'.data.name)"

$cena_currency = $json.'620'.data.price_overview.currency
Write-Output "Game currency: $cena_currency"
$cena = $json.'620'.data.price_overview.final / 100 / $cena_currency


if ([string]::IsNullOrWhiteSpace($cena)) {
    Write-Output "Price is unavailable"
}
elseif ($cena -eq 0 -or $cena -eq "0" -or $cena -match "free|darmow") {
    Write-Output "Game is free to play"
}
else {
    Write-Output "Game price $cena PLN"
}
