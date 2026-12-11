function Get-GtmContainer {
    <#
    .SYNOPSIS
    Lists containers in an account or gets one by ID.
    .DESCRIPTION
    Returns one object per result across all pages.
    .PARAMETER AccountId
    Numeric GTM account ID returned by Get-GtmAccount.
    .PARAMETER ContainerId
    Supply the ContainerId to fetch one resource directly. Omit it to list all pages.
    .PARAMETER Service
    An SDK client supplied directly or through the pipeline. When omitted, the command uses the current connection or starts one automatically.
    .INPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .OUTPUTS
    Google.Apis.TagManager.v2.Data.Container
    .EXAMPLE
    Get-GtmContainer -AccountId 1
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.Data.Container])]
    param(
        [Parameter(Mandatory)]
        [string] $AccountId,

        [string] $ContainerId,

        [Parameter(ValueFromPipeline)]
        [Google.Apis.TagManager.v2.TagManagerService] $Service = $script:connectedService
    )

    process {
        $ErrorActionPreference = 'Stop'
        $Service ??= New-GtmService
        if ($PSBoundParameters.ContainsKey('ContainerId')) {
            $Service.Accounts.Containers.Get("accounts/$AccountId/containers/$ContainerId").Execute()
        }
        else {
            $request = $Service.Accounts.Containers.List("accounts/$AccountId")
            Get-GtmPageItem -Request $request -Property 'Container'
        }
    }
}
