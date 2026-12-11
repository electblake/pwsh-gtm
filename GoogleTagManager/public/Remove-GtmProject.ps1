function Remove-GtmProject {
    <#
    .SYNOPSIS
    Previews or removes the recorded Tag Manager project setup.
    .DESCRIPTION
    For a module-created project, confirmation schedules the entire Google Cloud project for deletion, including resources added later. An existing project selected during setup is retained. Local cleanup removes the matching session and configuration while preserving the original client JSON.
    .INPUTS
    None
    .OUTPUTS
    None
    .EXAMPLE
    Remove-GtmProject -WhatIf
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param()

    $ErrorActionPreference = 'Stop'
    $PSNativeCommandUseErrorActionPreference = $true
    $directory = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager'
    $record = Join-Path $directory 'project.json'
    $project = Get-Content -LiteralPath $record -Raw | ConvertFrom-Json
    $target = "$($project.projectId) ($($project.projectNumber))"
    $action = if ($project.createdByModule -eq $true) {
        'Delete the entire Google Cloud project and its installed OAuth credentials'
    } else {
        'Remove local configuration only and keep the existing Google Cloud project'
    }
    if ($PSCmdlet.ShouldProcess($target, $action)) {
        $remote = gcloud projects describe $project.projectId --format=json | ConvertFrom-Json
        if ($remote.projectNumber -and $remote.projectNumber -eq $project.projectNumber -and $remote.projectId -eq $project.projectId) {
            if ($project.createdByModule -eq $true) {
                gcloud projects delete $remote.projectNumber --quiet --format=none
            }
            $config = Join-Path $directory 'config.ini'
            if (Test-Path -LiteralPath $config) {
                $registration = Get-Content -LiteralPath (Get-GtmClientPath) -Raw | ConvertFrom-Json
                if ($registration.installed.project_id -eq $project.projectId) {
                    $key = [Google.Apis.Util.Store.FileDataStore]::GenerateStoredKey(
                        $registration.installed.client_id, [Google.Apis.Auth.OAuth2.Responses.TokenResponse])
                    $token = Join-Path $directory 'oauth' $key
                    if (Test-Path -LiteralPath $token) {
                        Remove-Item -LiteralPath $token
                    }
                    Remove-Item -LiteralPath $config
                    $script:connectedService = $null
                }
            }
            Remove-Item -LiteralPath $record
        }
    }
}
