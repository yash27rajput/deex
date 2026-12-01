# ProGuard / R8 Rules for Win7 Android Shell (Android 7 - Android 16)

-keepattributes SourceFile,LineNumberTable
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod

# Keep ActivityOptions reflection for Android Freeform floating window mode
-keepclassmembers class android.app.ActivityOptions {
    public void setLaunchWindowingMode(int);
}

# Keep Kotlin Serialization & DataStore models
-keepclassmembers class com.example.model.** { *; }
-keep class kotlinx.coroutines.** { *; }
-dontwarn java.lang.invoke.StringConcatFactory
