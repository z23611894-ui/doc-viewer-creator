package com.codebox.editor

private val unsafeFileNameCharacters = Regex("[\\\\/:*?\"<>|]")

internal fun normalizeFileName(input: String, extension: String): String {
    val clean = input.trim()
        .replace(unsafeFileNameCharacters, "_")
        .trim('.', ' ')
        .ifBlank { "untitled" }
    val base = clean.substringBeforeLast('.', clean).ifBlank { "untitled" }
    return "$base.$extension"
}

internal fun replaceExtension(input: String, extension: String): String {
    val clean = input.trim().ifBlank { "untitled" }
    val base = clean.substringBeforeLast('.', clean).ifBlank { "untitled" }
    return "$base.$extension"
}
