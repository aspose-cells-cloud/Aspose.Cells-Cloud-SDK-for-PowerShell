# SaveOptionsData — Represents the data for a save operation, including the save options, target filename, and storage.
class SaveOptionsData {
    [SaveOptions]$SaveOptions
    [string]$Filename
    [string]$StorageName
}
