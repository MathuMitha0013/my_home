# MY HOME Android Release R8 / ProGuard Rules

# Keep Flutter embedding & MainActivity MethodChannels
-keep class com.myhome.my_home.** { *; }
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }

# Keep flutter_local_notifications scheduled alarm receivers & serialization models
-keep class com.dexterous.** { *; }
-keepclassmembers class com.dexterous.** { *; }
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod

# Keep AndroidX Biometric & Security Crypto classes
-keep class androidx.biometric.** { *; }
-keep class androidx.security.crypto.** { *; }

# Keep SQLite / sqlite3 JNI bindings
-keep class org.sqlite.** { *; }
-keep class com.sun.jna.** { *; }
-dontwarn com.sun.jna.**
-dontwarn java.lang.invoke.**
-dontwarn com.google.errorprone.annotations.**

# Optional Flutter deferred-components Play Core classes
-dontwarn com.google.android.play.core.**
