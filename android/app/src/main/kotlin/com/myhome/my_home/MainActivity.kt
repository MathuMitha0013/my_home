package com.myhome.my_home

import android.graphics.Bitmap
import android.media.MediaMetadataRetriever
import android.os.Handler
import android.os.Looper
import android.os.StatFs
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream
import kotlin.math.max
import kotlin.math.roundToInt

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "com.myhome/media_metadata"
        private const val SECURITY_CHANNEL = "com.myhome/security"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val mainHandler = Handler(Looper.getMainLooper())

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SECURITY_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "setSecureScreen" -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        mainHandler.post {
                            if (enabled) {
                                window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                            } else {
                                window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                            }
                        }
                        result.success(true)
                    }

                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getFreeDiskSpaceMb" -> {
                        try {
                            val stat = StatFs(applicationContext.filesDir.absolutePath)
                            val freeMb = (stat.availableBytes / (1024L * 1024L)).toInt()
                            result.success(freeMb)
                        } catch (_: Exception) {
                            result.success(null)
                        }
                    }

                    "extractVideoMetadata" -> {
                        val videoPath = call.argument<String>("path")
                        val thumbOutPath = call.argument<String>("thumbOutPath")
                        val maxEdge = call.argument<Int>("maxEdge") ?: 400
                        if (videoPath.isNullOrBlank()) {
                            result.success(null)
                            return@setMethodCallHandler
                        }
                        Thread {
                            val payload = extractVideoInfo(videoPath, thumbOutPath, maxEdge)
                            mainHandler.post { result.success(payload) }
                        }.start()
                    }

                    else -> result.notImplemented()
                }
            }
    }

    private fun extractVideoInfo(
        videoPath: String,
        thumbOutPath: String?,
        maxEdge: Int,
    ): Map<String, Any?> {
        val retriever = MediaMetadataRetriever()
        var durationMs = 0L
        var thumbWritten = false
        try {
            retriever.setDataSource(videoPath)
            val durStr = retriever.extractMetadata(
                MediaMetadataRetriever.METADATA_KEY_DURATION,
            )
            durationMs = durStr?.toLongOrNull() ?: 0L

            if (!thumbOutPath.isNullOrBlank()) {
                val frame = retriever.getFrameAtTime(
                    0L,
                    MediaMetadataRetriever.OPTION_CLOSEST_SYNC,
                )
                if (frame != null) {
                    val longest = max(frame.width, frame.height)
                    val scaled = if (longest > maxEdge && longest > 0) {
                        val ratio = maxEdge.toDouble() / longest.toDouble()
                        val w = max(1, (frame.width * ratio).roundToInt())
                        val h = max(1, (frame.height * ratio).roundToInt())
                        Bitmap.createScaledBitmap(frame, w, h, true)
                    } else {
                        frame
                    }
                    val outFile = File(thumbOutPath)
                    outFile.parentFile?.mkdirs()
                    FileOutputStream(outFile).use { fos ->
                        scaled.compress(Bitmap.CompressFormat.JPEG, 85, fos)
                    }
                    if (scaled !== frame) {
                        scaled.recycle()
                    }
                    frame.recycle()
                    thumbWritten = outFile.exists() && outFile.length() > 0L
                }
            }
        } catch (_: Exception) {
            // Return best-effort duration/thumbnail status cleanly on unsupported codecs.
        } finally {
            try {
                retriever.release()
            } catch (_: Exception) {
            }
        }
        return mapOf(
            "durationMs" to durationMs,
            "thumbWritten" to thumbWritten,
        )
    }
}

