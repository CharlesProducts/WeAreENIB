package com.CharlesProduct.weareenib.model.scan

sealed interface IdScannedEvent {

    data object SaveIdScanned: IdScannedEvent
    data class SetId(val id: String): IdScannedEvent

    data object ShowDialog: IdScannedEvent
    data object HideDialog: IdScannedEvent

    data class DeleteIdScanned(val idScanned: IdScanned): IdScannedEvent
}