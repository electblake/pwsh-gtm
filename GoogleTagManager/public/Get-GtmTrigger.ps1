function Get-GtmTrigger {
    <#
    .SYNOPSIS
    Lists triggers in a workspace or gets one by ID.
    .DESCRIPTION
    Returns one object per result across all pages. Results reflect the selected workspace, including unpublished changes.
    .PARAMETER AccountId
    Numeric GTM account ID returned by Get-GtmAccount.
    .PARAMETER ContainerId
    Numeric container ID from Get-GtmContainer. The public GTM- code cannot be used here.
    .PARAMETER WorkspaceId
    Workspace ID returned by Get-GtmWorkspace for this container.
    .PARAMETER TriggerId
    Supply the TriggerId to fetch one resource directly. Omit it to list all pages.
    .PARAMETER Service
    An SDK client supplied directly or through the pipeline. When omitted, the command uses the current connection or starts one automatically.
    .INPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .OUTPUTS
    Google.Apis.TagManager.v2.Data.Trigger
    .EXAMPLE
    Get-GtmTrigger -AccountId 1 -ContainerId 2 -WorkspaceId 3
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.Data.Trigger])]
    param(
        [Parameter(Mandatory)]
        [string] $AccountId,

        [Parameter(Mandatory)]
        [string] $ContainerId,

        [Parameter(Mandatory)]
        [string] $WorkspaceId,

        [string] $TriggerId,

        [Parameter(ValueFromPipeline)]
        [Google.Apis.TagManager.v2.TagManagerService] $Service = $script:connectedService
    )

    process {
        $ErrorActionPreference = 'Stop'
        $Service ??= New-GtmService
        if ($PSBoundParameters.ContainsKey('TriggerId')) {
            $Service.Accounts.Containers.Workspaces.Triggers.Get("accounts/$AccountId/containers/$ContainerId/workspaces/$WorkspaceId/triggers/$TriggerId").Execute()
        }
        else {
            $request = $Service.Accounts.Containers.Workspaces.Triggers.List("accounts/$AccountId/containers/$ContainerId/workspaces/$WorkspaceId")
            Get-GtmPageItem -Request $request -Property 'Trigger'
        }
    }
}
