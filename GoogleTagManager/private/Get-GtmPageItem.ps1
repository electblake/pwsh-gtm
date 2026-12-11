function Get-GtmPageItem {
    <#
    .SYNOPSIS
    Enumerates SDK list results across pages.
    .DESCRIPTION
    Executes the request and follows each continuation token, including on empty pages.
    .PARAMETER Request
    The initialized SDK list request. Its PageToken changes during enumeration.
    .PARAMETER Property
    The response collection name, such as Tag or Container.
    .INPUTS
    None
    .OUTPUTS
    System.Object
    .EXAMPLE
    Get-GtmPageItem -Request $request -Property Tag
    #>
    param($Request, $Property)

    $ErrorActionPreference = 'Stop'
    do {
        $response = $Request.Execute()
        foreach ($item in $response.$Property) {
            $item
        }
        $Request.PageToken = $response.NextPageToken
    } while ($Request.PageToken)
}
