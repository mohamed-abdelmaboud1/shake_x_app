package com.example.shake_x_app

import android.content.ContextWrapper
import android.content.Intent
import android.content.IntentFilter
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.os.BatteryManager
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel

class MainActivity : FlutterActivity(), SensorEventListener {

    // Battery Level Channel
    private val batteryChannelName = "battery_level_stream"
    private var batteryEventSink: EventChannel.EventSink? = null
    private val handler = Handler(Looper.getMainLooper())
    private val updateIntervalMillis = 5000L

    // Shake Detection Channel
    private val shakeChannelName = "shake_event_channel"
    private var shakeEventSink: EventChannel.EventSink? = null
    private lateinit var sensorManager: SensorManager
    private var accelerometer: Sensor? = null

    private var lastX = 0f
    private var lastY = 0f
    private var lastZ = 0f
    private var lastUpdate = 0L

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Setup Battery Level Stream
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, batteryChannelName)
            .setStreamHandler(
                object : EventChannel.StreamHandler {
                    override fun onListen(arguments: Any?, sink: EventChannel.EventSink?) {
                        batteryEventSink = sink
                        startBatteryUpdates()
                    }

                    override fun onCancel(arguments: Any?) {
                        stopBatteryUpdates()
                        batteryEventSink = null
                    }
                }
            )

        // Setup Shake Detection Stream
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, shakeChannelName)
            .setStreamHandler(
                object : EventChannel.StreamHandler {
                    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                        shakeEventSink = events
                        startShakeDetection()
                    }

                    override fun onCancel(arguments: Any?) {
                        stopShakeDetection()
                        shakeEventSink = null
                    }
                }
            )
    }

    // Battery Level Methods
    private val batteryUpdateTask = object : Runnable {
        override fun run() {
            batteryEventSink?.success(getBatteryLevel())
            handler.postDelayed(this, updateIntervalMillis)
        }
    }

    private fun startBatteryUpdates() {
        handler.post(batteryUpdateTask)
    }

    private fun stopBatteryUpdates() {
        handler.removeCallbacks(batteryUpdateTask)
    }

    private fun getBatteryLevel(): Int {
        val batteryStatus: Intent? = ContextWrapper(applicationContext)
            .registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        return batteryStatus?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
    }

    // Shake Detection Methods
    private fun startShakeDetection() {
        sensorManager = getSystemService(SENSOR_SERVICE) as SensorManager
        accelerometer = sensorManager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)
        sensorManager.registerListener(this, accelerometer, SensorManager.SENSOR_DELAY_NORMAL)
    }

    private fun stopShakeDetection() {
        if (::sensorManager.isInitialized) {
            sensorManager.unregisterListener(this)
        }
    }

    override fun onSensorChanged(event: SensorEvent?) {
        val curTime = System.currentTimeMillis()
        if (event == null) return

        if ((curTime - lastUpdate) > 100) { // check every 100ms
            val x = event.values[0]
            val y = event.values[1]
            val z = event.values[2]

            val deltaX = x - lastX
            val deltaY = y - lastY
            val deltaZ = z - lastZ

            val speed = Math.sqrt((deltaX * deltaX + deltaY * deltaY + deltaZ * deltaZ).toDouble()) / (curTime - lastUpdate) * 10000

            if (speed > 800) { // shake threshold
                shakeEventSink?.success(null) // send event to Flutter
            }

            lastX = x
            lastY = y
            lastZ = z
            lastUpdate = curTime
        }
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}

    override fun onDestroy() {
        super.onDestroy()
        stopBatteryUpdates()
        stopShakeDetection()
    }
}