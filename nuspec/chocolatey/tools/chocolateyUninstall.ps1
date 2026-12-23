$ErrorActionPreference = 'Stop'

Uninstall-BinFile -Name 'AzureDevOpsPolicyConfigurator'

$pp = Get-PackageParameters
if (!$pp.InstallDir) {
    $pp.InstallDir = "{0}\{1}" -f (Get-ToolsLocation), "AzureDevOpsPolicyConfigurator"
}

if (Test-Path $pp.InstallDir) {
    Remove-Item $pp.InstallDir -Recurse -Force
}
