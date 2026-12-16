$BaseFolder = $PSScriptRoot

Set-Location $BaseFolder
Get-ChildItem *.vsix | Remove-Item

Push-Location "$BaseFolder\PWSHUpdater"

& npm ci
if ($LASTEXITCODE -ne 0) {
    throw "npm ci failed with exit code $LASTEXITCODE."
}

Get-ChildItem index.js -ErrorAction SilentlyContinue | Remove-Item -ErrorAction SilentlyContinue
& npx --no-install tsc
if ($LASTEXITCODE -ne 0) {
    throw "TypeScript compilation failed with exit code $LASTEXITCODE."
}
Pop-Location

& tfx extension create --manifest-globs vss-extension.json