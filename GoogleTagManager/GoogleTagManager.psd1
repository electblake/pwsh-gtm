@{
    RootModule = 'GoogleTagManager.psm1'
    ModuleVersion = '0.1.0'
    GUID = '32b693aa-f74f-49bd-959b-d81fc9d938de'
    Description = 'Google Tag Manager API v2 through the official Google .NET SDK.'
    PowerShellVersion = '7.4'
    CompatiblePSEditions = @('Core')
    RequiredAssemblies = @(
        'lib/Google.Apis.Auth.dll'
        'lib/Google.Apis.Core.dll'
        'lib/Google.Apis.dll'
        'lib/Google.Apis.TagManager.v2.dll'
        'lib/GoogleTagManager.Auth.dll'
        'lib/Newtonsoft.Json.dll'
        'lib/System.CodeDom.dll'
        'lib/System.Management.dll'
    )
    FunctionsToExport = @('Connect-GoogleTagManager', 'Get-GoogleTagManagerAccount')
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()
}
