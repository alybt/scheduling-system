package com.example.schedulingSystem

import android.os.Bundle
import android.util.Log
import androidx.appcompat.app.AppCompatActivity
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request


class MainActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        // Get data from database
        getData()
    }

    private fun getData() {
        CoroutineScope(Dispatchers.IO).launch {
            try {
                val client = OkHttpClient()

                // Change this IP to your computer's IP address
                val request = Request.Builder()
                    .url("http://10.0.2.2/scheduling-api/get-data.php")
                    .build()

                val response = client.newCall(request).execute()
                val data = response.body?.string()

                withContext(Dispatchers.Main) {
                    // Print data to see it
                    Log.d("Database Data", data ?: "No data")
                    // You can now use this data in your app
                }

            } catch (e: Exception) {
                Log.e("Error", "Failed: ${e.message}")
            }
        }
    }
}
