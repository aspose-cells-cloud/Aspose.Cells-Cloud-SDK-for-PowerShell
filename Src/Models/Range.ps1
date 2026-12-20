# Range — Encapsulates the object that represents a range of cells within a spreadsheet.
class Range {
    [Nullable[int32]]$ColumnCount
    [Nullable[double]]$ColumnWidth
    [Nullable[int32]]$FirstColumn
    [Nullable[int32]]$FirstRow
    [string]$Name
    [string]$RefersTo
    [Nullable[int32]]$RowCount
    [Nullable[double]]$RowHeight
    [string]$Worksheet
}
