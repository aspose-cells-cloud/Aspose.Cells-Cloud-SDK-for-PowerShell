# JsonSaveOptions — Represents options of saving .json file.
class JsonSaveOptions : SaveOptions {
    [CellArea]$ExportArea
    [Nullable[bool]]$HasHeaderRow
    [Nullable[bool]]$ExportAsString
    [string]$Indent
}
