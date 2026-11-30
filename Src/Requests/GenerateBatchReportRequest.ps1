# GenerateBatchReportRequest — Generates a batch of reports from one Smart Marker template and a JSON array of records.
class GenerateBatchReportRequest : RequestOption {
    [string]$Data
    [string]$Template

    [string]$Format
    [string]$Mode
    [Nullable[bool]]$ZipOutput
    [string]$ReportObjectName
    [string]$Filename
    [string]$SheetName
    [string]$OutPath
    [string]$OutStorageName
    [Nullable[bool]]$AutoRowsFit
    [Nullable[bool]]$AutoColumnsFit
    [string]$Region
    [string]$Password

    GenerateBatchReportRequest([string]$data, [string]$template) {
        if ([string]::IsNullOrEmpty($data)) { throw [System.ArgumentException]::new('data is required') }
        if ([string]::IsNullOrEmpty($template)) { throw [System.ArgumentException]::new('template is required') }
        $this.Data = $data
        $this.Template = $template
    }

    [string] GetMethod() { return 'PUT' }
    [string] GetPath() {
        return '/v4.0/cells/report/generate/batch'
    }
    [hashtable] GetQueryParameters() {
        $q = @{}
        if (-not [string]::IsNullOrEmpty($this.Format)) { $q['format'] = $this.Format }
        if (-not [string]::IsNullOrEmpty($this.Mode)) { $q['mode'] = $this.Mode }
        if ($null -ne $this.ZipOutput) { $q['zipOutput'] = $this.ZipOutput }
        if (-not [string]::IsNullOrEmpty($this.ReportObjectName)) { $q['reportObjectName'] = $this.ReportObjectName }
        if (-not [string]::IsNullOrEmpty($this.Filename)) { $q['filename'] = $this.Filename }
        if (-not [string]::IsNullOrEmpty($this.SheetName)) { $q['sheetName'] = $this.SheetName }
        if (-not [string]::IsNullOrEmpty($this.OutPath)) { $q['outPath'] = $this.OutPath }
        if (-not [string]::IsNullOrEmpty($this.OutStorageName)) { $q['outStorageName'] = $this.OutStorageName }
        if ($null -ne $this.AutoRowsFit) { $q['AutoRowsFit'] = $this.AutoRowsFit }
        if ($null -ne $this.AutoColumnsFit) { $q['AutoColumnsFit'] = $this.AutoColumnsFit }
        if (-not [string]::IsNullOrEmpty($this.Region)) { $q['region'] = $this.Region }
        if (-not [string]::IsNullOrEmpty($this.Password)) { $q['password'] = $this.Password }
        return $q
    }
    [object] GetJsonBody() {
        return $null
    }
    [hashtable] GetMultipartForm() {
        $f = @{}
        $f['@' + [System.IO.Path]::GetFileName($this.Data)] = $this.Data
        $f['@' + [System.IO.Path]::GetFileName($this.Template)] = $this.Template
        return $f
    }
}
