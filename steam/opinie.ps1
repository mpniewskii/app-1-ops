$ErrorActionPreference = 'Stop'
$appid = 570
$nazwaGry = 'Dota 2'

$parametry = @{
    appid = $appid
    languages = @('all')
    num_per_page = 1
    purchase_type = 1
} | ConvertTo-Json -Compress

$json = Invoke-RestMethod -Uri 'https://api.steampowered.com/IUserReviewsService/GetAppReviews/v1/' -Body @{ input_json = $parametry } -UseBasicParsing -TimeoutSec 20
$podsumowanie = $json.response.query_summary

Write-Output "Game: $nazwaGry"
Write-Output "Review score: $($podsumowanie.review_score_desc)"
Write-Output "Total reviews: $($podsumowanie.total_reviews)"
