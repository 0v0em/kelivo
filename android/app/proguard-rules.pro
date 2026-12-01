-dontwarn com.gemalto.jp2.**
-dontwarn com.tom_roush.pdfbox.filter.JPXFilter

# Sherpa resolves classes and model/config fields by name through JNI.
-keep class com.k2fsa.sherpa.onnx.** { *; }
