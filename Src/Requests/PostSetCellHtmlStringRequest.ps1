# PostSetCellHtmlStringRequest — Set the HTML string containing data and specific formats in this cell.
class PostSetCellHtmlStringRequest : RequestOption {
    [string]$Name
    [string]$SheetName
    [string]$CellName
    [string]$HtmlContent

    [string]$Folder
    [string]$StorageName

    PostSetCellHtmlStringRequest([string]$name, [string]$sheetName, [string]$cellName, [string]$HtmlContent) {
        if ([string]::IsNullOrEmpty($name)) { throw [System.ArgumentException]::new('name is required') }
        if ([string]::IsNullOrEmpty($sheetName)) { throw [System.ArgumentException]::new('sheetName is required') }
        if ([string]::IsNullOrEmpty($cellName)) { throw [System.ArgumentException]::new('cellName is required') }
        if ([string]::IsNullOrEmpty($HtmlContent)) { throw [System.ArgumentException]::new('HtmlContent is required') }
        $this.Name = $name
        $this.SheetName = $sheetName
        $this.CellName = $cellName
        $this.HtmlContent = $HtmlContent
    }

    [string] GetMethod() { return 'POST' }
    [string] GetPath() {
        $p = '/v3.0/cells/{name}/worksheets/{sheetName}/cells/{cellName}/htmlstring'
        $p = $p.Replace('{name}', [Uri]::EscapeDataString([string]$this.Name))
        $p = $p.Replace('{sheetName}', [Uri]::EscapeDataString([string]$this.SheetName))
        $p = $p.Replace('{cellName}', [Uri]::EscapeDataString([string]$this.CellName))
        return $p
    }
    [hashtable] GetQueryParameters() {
        $q = @{}
        if (-not [string]::IsNullOrEmpty($this.Folder)) { $q['folder'] = $this.Folder }
        if (-not [string]::IsNullOrEmpty($this.StorageName)) { $q['storageName'] = $this.StorageName }
        return $q
    }
    [object] GetJsonBody() {
        return $this.HtmlContent
    }
    [hashtable] GetMultipartForm() {
        return @{}
    }
}
