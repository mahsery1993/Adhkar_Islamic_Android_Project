# قواعد R8 / ProGuard لتطبيق زاد الذاكرين
# الحفاظ على واجهة الجافاسكربت بين الويب والأندرويد حتى لا تتعطل الأزرار أو الإشعارات أو الموقع أو المشاركة
-keepattributes *Annotation*
-keepattributes JavascriptInterface

-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

-keep class com.islamic.adhkar.MainActivity$AndroidBridge {
    *;
}

# الحفاظ على مستقبل المنبهات في الخلفية وبيانات الأذكار
-keep class com.islamic.adhkar.DhikrAlarmReceiver {
    *;
}

-keep class com.islamic.adhkar.DhikrItem {
    *;
}

-keep class com.islamic.adhkar.NotificationHelper {
    *;
}
