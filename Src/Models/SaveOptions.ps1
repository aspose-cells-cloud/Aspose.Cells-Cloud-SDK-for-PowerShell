# SaveOptions — Represents all save options
class SaveOptions {
    [string]$SaveFormat
    [string]$CachedFileFolder
    [Nullable[bool]]$ClearData
    [Nullable[bool]]$CreateDirectory
    [Nullable[bool]]$EnableHTTPCompression
    [Nullable[bool]]$RefreshChartCache
    [Nullable[bool]]$SortNames
    [Nullable[bool]]$ValidateMergedAreas
    [Nullable[bool]]$MergeAreas
    [Nullable[bool]]$SortExternalNames
    [Nullable[bool]]$CheckExcelRestriction
    [Nullable[bool]]$UpdateSmartArt
    [Nullable[bool]]$EncryptDocumentProperties
}
