# Flutter Wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Prevent obfuscation of generic types
-keepattributes Signature

# Exceptions
-keepattributes Exceptions

# Retain source file names and line numbers for stack traces
-keepattributes SourceFile,LineNumberTable

# Retain annotations
-keepattributes *Annotation*

# Play Core and Flutter Deferred Components
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**
-keep class io.flutter.embedding.engine.deferredcomponents.** { *; }
