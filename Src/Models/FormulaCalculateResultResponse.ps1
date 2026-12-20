# FormulaCalculateResultResponse — Represents the response containing the calculated result of a formula in a specified worksheet.
class FormulaCalculateResultResponse : CellsCloudResponse {
    [string]$Worksheet
    [string]$Formula
    [object]$Result
}
