package com.CharlesProduct.weareenib.model.scan

import androidx.room.Dao
import androidx.room.Delete
import androidx.room.Insert
import androidx.room.Query
import kotlinx.coroutines.flow.Flow

@Dao
interface IdScannedDao {

    @Insert
    suspend fun insertId(id: IdScanned)

    @Delete
    suspend fun deleteId(id: IdScanned)

    @Query("SELECT * FROM idscanned")
    fun getIds() : Flow<List<IdScanned>>
}