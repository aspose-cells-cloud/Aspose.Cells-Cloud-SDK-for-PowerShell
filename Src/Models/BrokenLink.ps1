# BrokenLink — Represents a broken hyperlink found within a spreadsheet, including its location and target address.
class BrokenLink {
    [string]$Filename
    [string]$Worksheet
    [string]$Position
    [string]$LinkAddress
}
