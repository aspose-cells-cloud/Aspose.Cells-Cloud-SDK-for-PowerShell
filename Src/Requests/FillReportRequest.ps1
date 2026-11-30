# FillReportRequest — Fills JSON data into a new spreadsheet as a formatted table, without any template.
class FillReportRequest : RequestOption {
    [string]$Data

    [string]$Format
    [string]$Columns
    [string]$Filename
    [string]$OutPath
    [string]$OutStorageName
    [string]$Region
    [string]$Password

    FillReportRequest([string]$data) {
        if ([string]::IsNullOrEmpty($data)) { throw [System.ArgumentException]::new('data is required') }
        $this.Data = $data
    }

    [string] GetMethod() { return 'PUT' }
    [string] GetPath() {
        return '/v4.0/cells/report/fill'
    }
    [hashtable] GetQueryParameters() {
        $q = @{}
        if (-not [string]::IsNullOrEmpty($this.Format)) { $q['format'] = $this.Format }
        if (-not [string]::IsNullOrEmpty($this.Columns)) { $q['columns'] = $this.Columns }
        if (-not [string]::IsNullOrEmpty($this.Filename)) { $q['filename'] = $this.Filename }
        if (-not [string]::IsNullOrEmpty($this.OutPath)) { $q['outPath'] = $this.OutPath }
        if (-not [string]::IsNullOrEmpty($this.OutStorageName)) { $q['outStorageName'] = $this.OutStorageName }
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
        return $f
    }
}
