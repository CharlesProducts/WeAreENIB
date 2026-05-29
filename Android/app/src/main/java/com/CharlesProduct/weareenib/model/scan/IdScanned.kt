package com.CharlesProduct.weareenib.model.scan

import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity
data class IdScanned (
    @PrimaryKey val id : String
)
