function Get-GtmWorkspace {
    <#
    .SYNOPSIS
    Lists workspaces in a container or gets one by ID.
    .DESCRIPTION
    Returns one object per result across all pages.
    .PARAMETER AccountId
    Numeric GTM account ID returned by Get-GtmAccount.
    .PARAMETER ContainerId
    Numeric container ID from Get-GtmContainer. The public GTM- code cannot be used here.
    .PARAMETER WorkspaceId
    Supply the WorkspaceId to fetch one resource directly. Omit it to list all pages.
    .PARAMETER Service
    An SDK client supplied directly or through the pipeline. When omitted, the command uses the current connection or starts one automatically.
    .INPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .OUTPUTS
    Google.Apis.TagManager.v2.Data.Workspace
    .EXAMPLE
    Get-GtmWorkspace -AccountId 1 -ContainerId 2
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.Data.Workspace])]
    param(
        [Parameter(Mandatory)]
        [string] $AccountId,

        [Parameter(Mandatory)]
        [string] $ContainerId,

        [string] $WorkspaceId,

        [Parameter(ValueFromPipeline)]
        [Google.Apis.TagManager.v2.TagManagerService] $Service = $script:connectedService
    )

    process {
        $ErrorActionPreference = 'Stop'
        $Service ??= New-GtmService
        if ($PSBoundParameters.ContainsKey('WorkspaceId')) {
            $Service.Accounts.Containers.Workspaces.Get("accounts/$AccountId/containers/$ContainerId/workspaces/$WorkspaceId").Execute()
        }
        else {
            $request = $Service.Accounts.Containers.Workspaces.List("accounts/$AccountId/containers/$ContainerId")
            Get-GtmPageItem -Request $request -Property 'Workspace'
        }
    }
}
