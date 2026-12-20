# OoxmlSaveOptions — Represents options of saving ooxml file.
class OoxmlSaveOptions : SaveOptions {
    [Nullable[bool]]$ExportCellName
    [Nullable[bool]]$UpdateZoom
    [Nullable[bool]]$EnableZip64
    [Nullable[bool]]$EmbedOoxmlAsOleObject
    [string]$CompressionType
}
