function Get-GtmBuiltInVariable {
    <#
    .SYNOPSIS
    Lists enabled built-in variables in a workspace or filters by type.
    .DESCRIPTION
    Returns one object per result across all pages. Results reflect the selected workspace, including unpublished changes.
    .PARAMETER AccountId
    Numeric GTM account ID returned by Get-GtmAccount.
    .PARAMETER ContainerId
    Numeric container ID from Get-GtmContainer. The public GTM- code cannot be used here.
    .PARAMETER WorkspaceId
    Workspace ID returned by Get-GtmWorkspace for this container.
    .PARAMETER Type
    Filter enabled built-in variables by their GTM type.
    .PARAMETER Service
    An SDK client supplied directly or through the pipeline. When omitted, the command uses the current connection or starts one automatically.
    .INPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .OUTPUTS
    Google.Apis.TagManager.v2.Data.BuiltInVariable
    .EXAMPLE
    Get-GtmBuiltInVariable -AccountId 1 -ContainerId 2 -WorkspaceId 3
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.Data.BuiltInVariable])]
    param(
        [Parameter(Mandatory)]
        [string] $AccountId,

        [Parameter(Mandatory)]
        [string] $ContainerId,

        [Parameter(Mandatory)]
        [string] $WorkspaceId,

        [string] $Type,

        [Parameter(ValueFromPipeline)]
        [Google.Apis.TagManager.v2.TagManagerService] $Service = $script:connectedService
    )

    process {
        $ErrorActionPreference = 'Stop'
        $Service ??= New-GtmService
        $filterByType = $PSBoundParameters.ContainsKey('Type')
        $request = $Service.Accounts.Containers.Workspaces.BuiltInVariables.List("accounts/$AccountId/containers/$ContainerId/workspaces/$WorkspaceId")
        Get-GtmPageItem -Request $request -Property 'BuiltInVariable' |
            Where-Object { -not $filterByType -or $_.Type -eq $Type }
    }
}
