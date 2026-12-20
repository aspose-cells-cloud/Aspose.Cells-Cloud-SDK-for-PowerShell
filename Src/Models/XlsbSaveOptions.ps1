# XlsbSaveOptions — Represents the options of saving .xlsb file.
class XlsbSaveOptions : SaveOptions {
    [Nullable[bool]]$ExportAllColumnIndexes
    [string]$CompressionType
}
