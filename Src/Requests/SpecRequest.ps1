# SpecRequest — Get the specifications
class SpecRequest : RequestOption {
    [string]$Version

    [string]$Region
    [string]$Password

    SpecRequest([string]$version) {
        if ([string]::IsNullOrEmpty($version)) { throw [System.ArgumentException]::new('version is required') }
        $this.Version = $version
    }

    [string] GetMethod() { return 'GET' }
    [string] GetPath() {
        return '/v4.0/cells/swagger/spec'
    }
    [hashtable] GetQueryParameters() {
        $q = @{}
        $q['version'] = $this.Version
        if (-not [string]::IsNullOrEmpty($this.Region)) { $q['region'] = $this.Region }
        if (-not [string]::IsNullOrEmpty($this.Password)) { $q['password'] = $this.Password }
        return $q
    }
    [object] GetJsonBody() {
        return $null
    }
    [hashtable] GetMultipartForm() {
        return @{}
    }
}
