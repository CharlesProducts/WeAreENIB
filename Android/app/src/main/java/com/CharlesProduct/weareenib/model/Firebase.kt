package com.CharlesProduct.weareenib.model
import com.google.firebase.Timestamp
import com.google.firebase.firestore.FirebaseFirestore
import java.util.Date
import java.util.UUID

class FireDataManager private constructor() {

    val id: String = UUID.randomUUID().toString()

    companion object {
        val shared: FireDataManager by lazy { FireDataManager() }
    }

    fun userAsFoundEverybody(userName: String) {
        val actionData = hashMapOf(
            "userName" to userName,
            "timestamp" to Timestamp(Date())
        )

        val ref = FirebaseFirestore.getInstance().collection("userFinished").document(id)
        ref.set(actionData)
            .addOnSuccessListener {
                // Handle success
            }
            .addOnFailureListener { error ->
                println("DEBUG : Error while sending data ${error.localizedMessage}")
            }
    }
}