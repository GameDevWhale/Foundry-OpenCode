param(
    [Parameter(Mandatory = $true)][string]$Target,
    [Parameter(Mandatory = $true)][string]$Version
)

$ErrorActionPreference = 'Stop'
$root = Resolve-Path (Join-Path $PSScriptRoot '../..')
$cli = Join-Path $root "foundry-opencode/target/$Target/release/foundry-opencode.exe"
$gui = Join-Path $root "foundry-opencode-gui/target/$Target/release/foundry-opencode-gui.exe"

if ((& $cli version) -ne $Version -or $LASTEXITCODE -ne 0) {
    throw 'Unexpected CLI version'
}
if ((& $cli capabilities) -ne 'foundry-opencode-headless-v1' -or $LASTEXITCODE -ne 0) {
    throw 'CLI does not support installer operations'
}
if ((& $gui --version) -ne $Version -or $LASTEXITCODE -ne 0) {
    throw 'Unexpected GUI version'
}

$license = Join-Path $root 'foundry-opencode/LICENSE'
$archive = Join-Path $root "foundry-opencode-gui-$Target.zip"
Compress-Archive -LiteralPath $cli, $gui, $license -DestinationPath $archive -Force
