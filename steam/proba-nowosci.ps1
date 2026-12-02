$ErrorActionPreference = 'Stop'

if ($env:PROBA_BLEDU -eq 'true') {
    throw 'Proba bledu pobierania nowosci.'
} else {
    ./steam/nowosci.ps1
}