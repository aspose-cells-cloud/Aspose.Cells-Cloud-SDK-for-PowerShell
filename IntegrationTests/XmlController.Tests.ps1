using module ../AsposeCellsCloud.psd1

Describe 'XmlController' {
    BeforeAll {
        $TestData = Join-Path $PSScriptRoot '../testdata'
        $client = [AsposeCellsCloudClient]::new(
            $env:CellsCloudClientId,
            $env:CellsCloudClientSecret,
            $env:CellsCloudApiBaseUrl)
        $hasCreds = -not [string]::IsNullOrEmpty($env:CellsCloudClientId) -and -not [string]::IsNullOrEmpty($env:CellsCloudClientSecret)
        $client.Timeout = 90   # seconds; default 30 times out too often on a slow cloud
        $client.Retries = 1   # transient retry (network/408/429/5xx); never 4xx
    }

    It 'PostWorkbookExportXML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Template.xlsx'), 'TestData/In/Template_XmlController_PostWorkbookExportXML.xlsx')
        $null = $client.Do($upload)
        $request = [PostWorkbookExportXMLRequest]::new('Template_XmlController_PostWorkbookExportXML.xlsx')
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

    It 'PostWorkbookImportXML' {
        if (-not $hasCreds) { Set-ItResult -Skipped -Because 'CellsCloudClientId/CellsCloudClientSecret not set'; return }
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'Template.xlsx'), 'TestData/In/Template_XmlController_PostWorkbookImportXML.xlsx')
        $null = $client.Do($upload)
        $upload = [UploadFileRequest]::new((Join-Path $TestData 'data.xml'), 'TestData/In/data.xml')
        $null = $client.Do($upload)
        $class1 = [ImportXMLRequest]::new()
        $class2 = [DataSource]::new()
        $class2.DataSourceType = 'CloudFileSystem'
        $class2.DataPath = 'TestData/In/data.xml'
        $class1.XMLFileSource = $class2
        $class3 = [ImportPosition]::new()
        $class3.SheetName = 'Sheet1'
        $class3.RowIndex = 3
        $class3.ColumnIndex = 4
        $class1.ImportPosition = $class3
        $request = [PostWorkbookImportXMLRequest]::new('Template_XmlController_PostWorkbookImportXML.xlsx', $class1)
        $request.Folder = 'TestData/In'

        $response = $client.Do($request)
        $response.ToString() | Should -Not -BeNullOrEmpty
    }

}
