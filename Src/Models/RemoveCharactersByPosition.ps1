# RemoveCharactersByPosition — Specifies which characters to remove based on their position within the text.
class RemoveCharactersByPosition {
    [Nullable[int32]]$TheFirstNCharacters
    [Nullable[int32]]$TheLastNCharacters
    [string]$AllCharactersBeforeText
    [string]$AllCharactersAfterText
}
