$ErrorActionPreference = 'Stop'
$app = Join-Path $PSScriptRoot '../src/Kiddoview/bin/Release/net10.0/Kiddoview.dll'
$output = New-TemporaryFile
$process = $null

try {
    $process = Start-Process dotnet -ArgumentList "`"$app`" --urls http://127.0.0.1:0" `
        -RedirectStandardOutput $output.FullName -PassThru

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

    $response = Invoke-WebRequest -Uri $address.Groups[1].Value -TimeoutSec 10 -SkipHttpErrorCheck
    if ($response.StatusCode -ne 200 -or
        $response.Content -notmatch '<h1>Kiddoview</h1>' -or
        $response.Content -notmatch '<dd>Alma Demo</dd>') {
        $log = Get-Content -LiteralPath $output.FullName -Raw
        throw "Expected the Kiddoview home page with demo data. HTTP $($response.StatusCode). Output: $log"
    }

    Write-Output 'Smoke test passed: Kiddoview served its home page with demo data.'
}
finally {
    if ($null -ne $process -and -not $process.HasExited) {
        Stop-Process -InputObject $process
        $process.WaitForExit()
    }
    Remove-Item -LiteralPath $output.FullName
}
