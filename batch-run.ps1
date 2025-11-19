# make sure reports dir exists
$reportsDir = "reports"
if (-not (Test-Path $reportsDir)) {
    New-Item -ItemType Directory -Path $reportsDir | Out-Null
}
# if reports dir exists and has files in it, remove them
if (Test-Path $reportsDir) {
    Get-ChildItem $reportsDir | Remove-Item
}
# exit
$env:K6_OUT = $reportsDir

# run all tests in src/testcase directory recursively and files ending in .js or .ts
$files = Get-ChildItem -Path "src/testcase" -Include *.js,*.ts -Recurse

foreach ($file in $files) {
    $name = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
    $outFile = Join-Path $env:K6_OUT "$name.csv"

    Write-Host "Running $($file.FullName) -> $outFile"

    k6 run $file.FullName --out "csv=$outFile"
    if ($LASTEXITCODE -ne 0) {
        Write-Error "k6 run failed for $($file.FullName)"
    }else {
        Write-Host "k6 run succeeded for $($file.FullName)" 
    }
}
