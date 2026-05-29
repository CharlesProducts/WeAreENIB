package com.CharlesProduct.weareenib.model
import android.content.Context
import android.content.SharedPreferences

fun Context.getPreferences(): SharedPreferences {
    return getSharedPreferences("app_preferences", Context.MODE_PRIVATE)
}

fun Context.setUserFinished() {
    val preferences = getPreferences()
    preferences.edit().putBoolean("userFinished", true).apply()
}

fun Context.getUserFinished(): Boolean {
    val preferences = getPreferences()
    return preferences.getBoolean("userFinished", false)
}

