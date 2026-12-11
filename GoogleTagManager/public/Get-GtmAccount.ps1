function Get-GtmAccount {
    <#
    .SYNOPSIS
    Lists accounts accessible to the signed-in user or gets one by ID.
    .DESCRIPTION
    Returns one object per result across all pages.
    .PARAMETER AccountId
    Supply the AccountId to fetch one resource directly. Omit it to list all pages.
    .PARAMETER Service
    An SDK client supplied directly or through the pipeline. When omitted, the command uses the current connection or starts one automatically.
    .INPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .OUTPUTS
    Google.Apis.TagManager.v2.Data.Account
    .EXAMPLE
    Get-GtmAccount | Select-Object -ExpandProperty AccountId
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.Data.Account])]
    param(
        [string] $AccountId,

        [Parameter(ValueFromPipeline)]
        [Google.Apis.TagManager.v2.TagManagerService] $Service = $script:connectedService
    )

    process {
        $ErrorActionPreference = 'Stop'
        $Service ??= New-GtmService
        if ($PSBoundParameters.ContainsKey('AccountId')) {
            $Service.Accounts.Get("accounts/$AccountId").Execute()
        }
        else {
            Get-GtmPageItem -Request $Service.Accounts.List() -Property 'Account'
        }
    }
}
