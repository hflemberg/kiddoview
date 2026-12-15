$ErrorActionPreference = 'Stop'
$project = Resolve-Path (Join-Path $PSScriptRoot '../src/Kiddoview')
$app = Join-Path $project 'bin/Release/net10.0/Kiddoview.dll'
$output = New-TemporaryFile
$process = $null

try {
    $startOptions = @{
        WorkingDirectory = $project.Path
        RedirectStandardOutput = $output.FullName
        PassThru = $true
    }
    if ($IsWindows) { $startOptions.WindowStyle = 'Hidden' }
    $process = Start-Process dotnet -ArgumentList "`"$app`" --urls http://127.0.0.1:0" @startOptions

    $deadline = (Get-Date).AddSeconds(30)
    do {
        $process.Refresh()
        $log = (Get-Content -LiteralPath $output.FullName) -join "`n"
        $address = [regex]::Match($log, 'Now listening on: (http://127\.0\.0\.1:\d+)')
        if ($address.Success -or $process.HasExited) { break }
        Start-Sleep -Milliseconds 200
    } while ((Get-Date) -lt $deadline)

    if (-not $address.Success) {
        throw "Kiddoview did not start listening. Output: $log"
    }

    $base = $address.Groups[1].Value
    $login = (Invoke-WebRequest "$base/" -TimeoutSec 10).Content
    $today = (Invoke-WebRequest "$base/overblik" -TimeoutSec 10).Content
    $week = (Invoke-WebRequest "$base/overblik?visning=uge" -TimeoutSec 10).Content
    $tuesday = (Invoke-WebRequest "$base/overblik?visning=dag&dato=2026-12-08" -TimeoutSec 10).Content
    $css = (Invoke-WebRequest "$base/overview.css" -Headers @{ 'Accept-Encoding' = 'gzip, deflate, br' } -TimeoutSec 10).Content
    if ($login -notmatch '<h1[^>]*>Kiddoview</h1>' -or
        $login -notmatch 'href="/overblik"' -or
        $css -notmatch '\.schedule-entry' -or
        $today -notmatch '08\.10' -or $today -notmatch '08\.55' -or
        $today -notmatch 'Lav opgave 4 og 5' -or $today -notmatch 'Aflever biblioteksbogen' -or
        $today -notmatch 'value="100" data-state="done"' -or
        $today -notmatch 'value="49" data-state="active"' -or
        $today -notmatch 'value="0" data-state="future"' -or
        ([regex]::Matches($week, 'class="week-day').Count -ne 7) -or
        $week -notmatch 'href="/overblik\?visning=dag&amp;dato=2026-12-08"' -or
        [System.Net.WebUtility]::HtmlDecode($tuesday) -notmatch 'Husk gymnastiktøj' -or $tuesday -match '<progress' -or
        $tuesday -notmatch 'class="brand" href="/overblik"') {
        throw 'Expected the demo login, styled day and week, lesson progress states and navigation.'
    }

    Write-Output 'Smoke test passed: login, CSS, day, week, navigation and lesson progress.'
}
finally {
    if ($null -ne $process -and -not $process.HasExited) {
        Stop-Process -InputObject $process
        $process.WaitForExit()
    }
    Remove-Item -LiteralPath $output.FullName
}
