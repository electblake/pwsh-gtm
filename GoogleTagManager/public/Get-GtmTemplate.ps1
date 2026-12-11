function Get-GtmTemplate {
    <#
    .SYNOPSIS
    Lists custom templates in a workspace or gets one by ID.
    .DESCRIPTION
    Returns one object per result across all pages. Results reflect the selected workspace, including unpublished changes.
    .PARAMETER AccountId
    Numeric GTM account ID returned by Get-GtmAccount.
    .PARAMETER ContainerId
    Numeric container ID from Get-GtmContainer. The public GTM- code cannot be used here.
    .PARAMETER WorkspaceId
    Workspace ID returned by Get-GtmWorkspace for this container.
    .PARAMETER TemplateId
    Supply the TemplateId to fetch one resource directly. Omit it to list all pages.
    .PARAMETER Service
    An SDK client supplied directly or through the pipeline. When omitted, the command uses the current connection or starts one automatically.
    .INPUTS
    Google.Apis.TagManager.v2.TagManagerService
    .OUTPUTS
    Google.Apis.TagManager.v2.Data.CustomTemplate
    .EXAMPLE
    Get-GtmTemplate -AccountId 1 -ContainerId 2 -WorkspaceId 3
    #>
    [CmdletBinding()]
    [OutputType([Google.Apis.TagManager.v2.Data.CustomTemplate])]
    param(
        [Parameter(Mandatory)]
        [string] $AccountId,

        [Parameter(Mandatory)]
        [string] $ContainerId,

        [Parameter(Mandatory)]
        [string] $WorkspaceId,

        [string] $TemplateId,

        [Parameter(ValueFromPipeline)]
        [Google.Apis.TagManager.v2.TagManagerService] $Service = $script:connectedService
    )

    process {
        $ErrorActionPreference = 'Stop'
        $Service ??= New-GtmService
        if ($PSBoundParameters.ContainsKey('TemplateId')) {
            $Service.Accounts.Containers.Workspaces.Templates.Get("accounts/$AccountId/containers/$ContainerId/workspaces/$WorkspaceId/templates/$TemplateId").Execute()
        }
        else {
            $request = $Service.Accounts.Containers.Workspaces.Templates.List("accounts/$AccountId/containers/$ContainerId/workspaces/$WorkspaceId")
            Get-GtmPageItem -Request $request -Property 'Template'
        }
    }
}
