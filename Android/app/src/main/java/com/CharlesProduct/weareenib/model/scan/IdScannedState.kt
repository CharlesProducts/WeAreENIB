package com.CharlesProduct.weareenib.model.scan

data class IdScannedState (
    val idScannedList : List<IdScanned> = emptyList(),
    var id : String = "",
    val isScanning : Boolean = false
)