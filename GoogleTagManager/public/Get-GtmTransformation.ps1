function Get-GtmTransformation {
    <#
    .SYNOPSIS
    Lists server-side transformations in a workspace or gets one by ID.
    .DESCRIPTION
    Returns one object per result across all pages. Results reflect the selected workspace, including unpublished changes.
    .PARAMETER AccountId
    Numeric GTM account ID returned by Get-GtmAccount.
    .PARAMETER ContainerId
    Numeric container ID from Get-GtmContainer. The public GTM- code cannot be used here.
    .PARAMETER WorkspaceId
    Workspace ID returned by Get-GtmWorkspace for this container.
    .PARAMETER TransformationId
    Supply the TransformationId to fetch one resource directly. Omit it to list all pages.
    .PARAMETER Service
    An SDK client supplied directly or through the pipeline. When omitted, the command uses the current connection or starts one automatically.
    .INPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .OUTPUTS
    Google.Apis.TagManager.v2.Data.Transformation
    .EXAMPLE
    Get-GtmTransformation -AccountId 1 -ContainerId 2 -WorkspaceId 3
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.Data.Transformation])]
    param(
        [Parameter(Mandatory)]
        [string] $AccountId,

        [Parameter(Mandatory)]
        [string] $ContainerId,

        [Parameter(Mandatory)]
        [string] $WorkspaceId,

        [string] $TransformationId,

        [Parameter(ValueFromPipeline)]
        [Google.Apis.TagManager.v2.TagManagerService] $Service = $script:connectedService
    )

    process {
        $ErrorActionPreference = 'Stop'
        $Service ??= New-GtmService
        if ($PSBoundParameters.ContainsKey('TransformationId')) {
            $Service.Accounts.Containers.Workspaces.Transformations.Get("accounts/$AccountId/containers/$ContainerId/workspaces/$WorkspaceId/transformations/$TransformationId").Execute()
        }
        else {
            $request = $Service.Accounts.Containers.Workspaces.Transformations.List("accounts/$AccountId/containers/$ContainerId/workspaces/$WorkspaceId")
            Get-GtmPageItem -Request $request -Property 'Transformation'
        }
    }
}
