# BrokenLinksResponse — Represents the response containing a list of broken external links found in a workbook.
class BrokenLinksResponse : CellsCloudResponse {
    [BrokenLink[]]$BrokenLinks
}
