# ImageOrPrintOptions — Allows to specify options when rendering worksheet to images, printing worksheet or rendering chart to image.
class ImageOrPrintOptions {
    [string]$TextCrossType
    [string]$GridlineType
    [Nullable[bool]]$OutputBlankPageWhenNothingToPrint
    [Nullable[bool]]$CheckWorkbookDefaultFont
    [string]$DefaultFont
    [Nullable[bool]]$IsOptimized
    [Nullable[int32]]$PageCount
    [Nullable[int32]]$PageIndex
    [Nullable[bool]]$IsFontSubstitutionCharGranularity
    [Nullable[bool]]$Transparent
    [Nullable[bool]]$OnlyArea
    [Nullable[bool]]$SVGFitToViewPort
    [string]$EmbededImageNameInSvg
    [Nullable[bool]]$AllColumnsInOnePagePerSheet
    [Nullable[bool]]$PrintWithStatusDialog
    [Nullable[int32]]$HorizontalResolution
    [Nullable[int32]]$VerticalResolution
    [string]$DefaultEditLanguage
    [string]$TiffColorDepth
    [string]$TiffCompression
    [string]$PrintingPage
    [Nullable[int32]]$Quality
    [string]$ImageType
    [Nullable[bool]]$OnePagePerSheet
    [string]$TiffBinarizationMethod
}
