# CodegenSpecRequest — Generates codegen specification.
class CodegenSpecRequest : RequestOption {

    [string]$Region
    [string]$Password

    [string] GetMethod() { return 'GET' }
    [string] GetPath() {
        return '/v4.0/cells/codegen/spec'
    }
    [hashtable] GetQueryParameters() {
        $q = @{}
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
