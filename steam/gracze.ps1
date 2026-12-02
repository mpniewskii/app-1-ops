$ErrorActionPreference = 'Stop'
$gra = Get-Content -LiteralPath 'steam/gra.json' -Raw | ConvertFrom-Json
$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$($gra.appid)"
$json = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

Write-Output "$($gra.nazwa) - Current players: $($json.response.player_count)"