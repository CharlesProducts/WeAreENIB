package com.CharlesProduct.weareenib.model.scan

import androidx.room.Database
import androidx.room.RoomDatabase

@Database(
    entities = [IdScanned::class],
    version = 1
)
abstract class IdScannedDatabase : RoomDatabase() {

    abstract  val dao : IdScannedDao

}