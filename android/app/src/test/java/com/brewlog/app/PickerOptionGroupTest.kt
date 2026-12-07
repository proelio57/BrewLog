package com.brewlog.app

import com.brewlog.app.ui.components.PickerOption
import org.junit.Assert.assertEquals
import org.junit.Test

class PickerOptionGroupTest {
    @Test fun beansAreListedUnderTheirRoaster() {
        val groups = PickerOption.grouped(listOf(
            PickerOption("1", "Sticky Pudding", "DAK Coffee"),
            PickerOption("2", "Äthiopien", "Pure Coffee"),
            PickerOption("3", "Blackberry Dust", "DAK COFFEE"),
            PickerOption("4", "Guji", ""),
        ))
        assertEquals(listOf("DAK Coffee", "Pure Coffee", "Other"), groups.map { it.first })
        assertEquals(listOf("Blackberry Dust", "Sticky Pudding"), groups[0].second.map { it.name })
    }
}
