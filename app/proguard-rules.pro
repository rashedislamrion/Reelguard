# ReelGuard ProGuard / R8 Rules
-keepattributes *Annotation*,Signature,InnerClasses,EnclosingMethod

# Keep Compose reflection entrypoints
-keepclassmembers class * extends androidx.compose.ui.node.LayoutNode { *; }

# Keep model data classes
-keepclassmembers class com.reelguard.app.** { *; }
