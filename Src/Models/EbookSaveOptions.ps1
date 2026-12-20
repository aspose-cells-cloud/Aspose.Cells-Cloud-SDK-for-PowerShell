# EbookSaveOptions — Represents options of saving an ebook file (e.g. EPUB, MOBI). Inherits HTML export options to generate the ebook content.
class EbookSaveOptions : HtmlSaveOptions {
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
