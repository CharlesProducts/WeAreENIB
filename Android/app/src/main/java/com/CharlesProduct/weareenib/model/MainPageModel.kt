package com.CharlesProduct.weareenib.model

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.CharlesProduct.weareenib.model.scan.IdScanned
import com.CharlesProduct.weareenib.model.scan.IdScannedDao
import com.CharlesProduct.weareenib.model.scan.IdScannedEvent
import com.CharlesProduct.weareenib.model.scan.IdScannedState
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

class MainPageModel (
    private val dao : IdScannedDao
) : ViewModel() {

    private val _idScannedList = dao.getIds().stateIn(viewModelScope, SharingStarted.WhileSubscribed(), emptyList())
    private val _state = MutableStateFlow(IdScannedState())
    val state = combine(_state, _idScannedList) { state, idScannedList ->
        state.copy(
            idScannedList = idScannedList
        )
    }.stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), IdScannedState())

    fun onEvent(event: IdScannedEvent) {
        when(event) {
            is IdScannedEvent.DeleteIdScanned -> {
                viewModelScope.launch {
                    dao.deleteId(event.idScanned)
                }
            }
            is IdScannedEvent.SetId -> {
                _state.update { it.copy(
                    id = event.id
                ) }
            }
            IdScannedEvent.SaveIdScanned -> {
                val id = state.value.id
                if (id.isBlank()) {
                    return
                }

                val idScanned = IdScanned(
                    id = id
                )
                viewModelScope.launch {
                    dao.insertId(idScanned)
                }
                _state.update { it.copy(
                    isScanning = false,
                    id = ""
                ) }
            }
            IdScannedEvent.ShowDialog -> {
                _state.update { it.copy(
                    isScanning = true
                ) }
            }
            IdScannedEvent.HideDialog -> {
                _state.update { it.copy(
                    isScanning = false
                ) }
            }
        }
    }
}











