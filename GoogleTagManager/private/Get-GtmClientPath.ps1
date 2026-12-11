function Get-GtmClientPath {
    <#
    .SYNOPSIS
    Reads the configured Desktop OAuth client path.
    .DESCRIPTION
    Reads ClientSecretPath from the current user’s GoogleTagManager/config.ini file.
    .INPUTS
    None
    .OUTPUTS
    System.String
    .EXAMPLE
    Get-GtmClientPath
    #>
    $config = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager/config.ini'
    (Get-Content -LiteralPath $config | Where-Object { $_ -like 'ClientSecretPath=*' }) -split '=', 2 |
        Select-Object -Last 1
}
