package com.codebox.editor

import org.junit.Assert.assertEquals
import org.junit.Test

class ProjectSmokeTest {
    @Test
    fun normalizeAddsSelectedExtensionWithoutChangingBaseName() {
        assertEquals("main.py", normalizeFileName("main", "py"))
        assertEquals("notes.json", normalizeFileName("notes.txt", "json"))
    }

    @Test
    fun normalizeReplacesUnsafePathCharacters() {
        assertEquals("my_file.py", normalizeFileName("my/file", "py"))
    }

    @Test
    fun replaceExtensionKeepsMultiPartBaseName() {
        assertEquals("index.backup.html", replaceExtension("index.backup.py", "html"))
    }
}
