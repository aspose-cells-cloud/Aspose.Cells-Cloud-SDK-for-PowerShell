# TxtSaveOptions — Represents the options of saving .txt file.
class TxtSaveOptions : SaveOptions {
    [string]$QuoteType
    [string]$Separator
    [string]$SeparatorString
    [Nullable[bool]]$AlwaysQuoted
}
