function New-GtmProject {
    <#
    .SYNOPSIS
    Configures a Google Cloud project for Tag Manager.
    .DESCRIPTION
    Lists projects from the active gcloud account. Select an ID, resume setup, or enter NEW to create a project. Setup enables the API and records the path to your Desktop OAuth JSON in config.ini.
    .INPUTS
    None
    .OUTPUTS
    None
    .EXAMPLE
    New-GtmProject -WhatIf
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param()

    $ErrorActionPreference = 'Stop'
    $PSNativeCommandUseErrorActionPreference = $true
    $directory = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'GoogleTagManager'
    $record = Join-Path $directory 'project.json'
    if ($PSCmdlet.ShouldProcess('PowerShell GTM', 'Select or create a project, enable Tag Manager and configure OAuth')) {
        $projects = @(gcloud projects list --filter=lifecycleState:ACTIVE --format=json | ConvertFrom-Json)
        $projects | Format-Table name, projectId | Out-Host
        $choices = @{}
        foreach ($entry in $projects) { $choices[$entry.projectId] = $entry }
        $previous = $null
        if (Test-Path -LiteralPath $record) {
            $previous = Get-Content -LiteralPath $record -Raw | ConvertFrom-Json
            Write-Host "Press Enter to resume $($previous.projectId)."
            $choices[''] = $choices[$previous.projectId]
        }
        $selection = Read-Host 'Paste a project ID above or type NEW to create a project'
        if ($selection -eq 'NEW') {
            $project = gcloud projects create --name='PowerShell GTM' --format=json | ConvertFrom-Json
            $owned = $true
        } else {
            $project = $choices[$selection].PSObject.Copy()
            $owned = $previous.createdByModule -and $previous.projectNumber -eq $project.projectNumber -and $previous.projectId -eq $project.projectId
        }
        $destination = Join-Path $directory 'config.ini'
        if (Test-Path -LiteralPath $destination) {
            $installed = Get-Content -LiteralPath (Get-GtmClientPath) -Raw | ConvertFrom-Json
            if ($installed.installed.project_id -eq $project.projectId) {
                Write-Host "Desktop OAuth is already configured for $($project.projectId)."
                return
            }
        }
        $project = $project | Select-Object projectId, projectNumber, @{Name='createdByModule'; Expression={ $owned }}
        [IO.Directory]::CreateDirectory($directory) | Out-Null
        if (-not (Test-Path -LiteralPath $destination)) {
            $project | ConvertTo-Json | Set-Content -LiteralPath $record
        }
        gcloud services enable tagmanager.googleapis.com "--project=$($project.projectId)" --format=none
        $email = gcloud config get-value account
        $console = 'https://console.cloud.google.com/auth'
        $clients = "$console/clients?project=$($project.projectId)"
        Write-Host @"
Google Auth Platform  |  $($project.projectId)

1. Get started > App information
   App name: PowerShell GTM
   User support email: $email
   Audience: Internal for your organization only, or External for other Google accounts.
   Contact information: $email
   Finish: Review the policy, accept if you agree, then select Create.

2. For External apps in Testing, add each sign-in email under Audience > Test users.
   $console/audience?project=$($project.projectId)
   Suggested test user: $email
   Data Access > Add or remove scopes > Manually add scopes > Update > Save
   https://www.googleapis.com/auth/tagmanager.readonly

3. Clients > Create client
   $clients
   Application type: Desktop app
   Name: PowerShell GTM Desktop
   Select Create, then Download JSON before closing the dialog.
"@
        Start-Process $clients
        $download = Read-Host 'Paste the full path to the downloaded Desktop app JSON file'
        $client = Get-Item -LiteralPath $download.Trim('"')
        "ClientSecretPath=$($client.FullName)" | Set-Content -LiteralPath $destination
        $project | ConvertTo-Json | Set-Content -LiteralPath $record
        $script:connectedService = $null
    }
}
