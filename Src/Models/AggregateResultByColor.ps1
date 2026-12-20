# AggregateResultByColor — Represents the result of an aggregate operation grouped by cell background or font color.
class AggregateResultByColor {
    [string]$AggregateOperation
    [string]$ColorName
    [Nullable[int32]]$Count
    [Nullable[double]]$Sum
    [Nullable[double]]$MaxValue
    [Nullable[double]]$MinValue
    [Nullable[double]]$AverageValue
}
