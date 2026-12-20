# OdsSaveOptions — Represents options of saving .ods file.
class OdsSaveOptions : SaveOptions {
    [string]$GeneratorType
    [string]$OdfStrictVersion
    [Nullable[bool]]$IgnorePivotTables
}
