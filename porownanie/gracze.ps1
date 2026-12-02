param([int]$AppId)

$ErrorActionPreference = 'Stop'
$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$AppId"
$json = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

Write-Output "Game ID: $AppId"
Write-Output "Current players: $($json.response.player_count)"
