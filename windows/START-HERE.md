# DeviceLens 2.2.0 • Windows

فك ضغط الحزمة الخارجية في مجلد محلي غير متزامن وقابل للكتابة. لا يلزم تشغيل أي ملف للفحص عند الاستخدام اليدوي.

- **يدويًا** افتح Panel.html في متصفحك أو استخدم DeviceLens.zip داخل تطبيق يدعم استيراد الإضافات. اكتب المنتج وإصداره، ثم اختر «راجع الآن» وانسخ الطلب للمحادثة. اللوحة لا تنفذ البحث أو الجدولة بمفردها.
- **فحص اختياري** راجع Scan.cmd وScan.ps1. شغّل Scan.cmd واختر 1 للنظام والشبكة والجدار، أو 2 لإضافة التطبيقات والخدمات. اكتب YES لتأكيد فحص واحد. الإلغاء لا ينشئ تقريرًا. يفضّل المشغّل PowerShell 7 في PATH، ويستخدم Windows PowerShell إن لم يجده. احترم سياسة الجهاز إذا منعت تشغيل السكربت.
- **مشاركة محدودة** افتح Panel.html وحدد تقرير الفحص الموسع من reports. اختر البرامج العامة المطلوبة فقط ثم أضف المحدد وراجع النص قبل نسخه. لا تُرسل الخدمات أو معلومات الجهاز من هذه الشاشة. لا ترفع التقرير إلى GitHub. احذف النسخ المحلية عند انتهاء الحاجة إليها.
- **موصل اختياري** للتطبيقات الداعمة لـ MCP المحلي على ويندوز، استورد DeviceLens-Desktop.zip بدل النسخة اليدوية. يتطلب Node.js 22+ على PATH وإمكانية تشغيل PowerShell. لا تعتبره متصلًا إلا عند ظهور inventory_windows. تنتقل بيانات الفحص بعد موافقتك إلى المحادثة مباشرة. إن لم يتصل استخدم الفحص المحلي.
- **التغطية** قد تكون جزئية. أنواع المحولات لا تثبت الاتصال بالإنترنت. إعدادات الجدار المحفوظة ليست تأكيدًا للحماية الفعلية. الخدمات المسجّلة قد تكون متوقفة. الفحص لا يفحص أجهزة أخرى ولا يجمع قائمة تحديثات Windows Update. مراجعة التنبيهات عبر الويب منفصلة.

## English

Extract the outer ZIP to a writable local folder outside cloud sync. Open Panel.html for manual entry, or import DeviceLens.zip where supported. Copy review or scheduling requests to your chat. The offline page does not search or schedule by itself.

Optional one-time report: review Scan.cmd and Scan.ps1, run Scan.cmd, select 1 (system) or 2 (full), then type YES. PowerShell 7 on PATH is preferred, with Windows PowerShell as fallback. Respect the local script policy. Review the JSON under reports. Open Panel.html to select only public software names and versions from a full report. Delete reports after use. Never post them in public issues.

For a compatible Windows local MCP host, import DeviceLens-Desktop.zip instead of the manual plugin. Node.js 22+ on PATH and PowerShell are required. Verify inventory_windows is listed. A confirmed call returns the inventory to the host chat. Use Scan.cmd if the host does not start the tool.

Read coverage, warnings and failed. Adapter types do not establish internet access. Local firewall settings are not effective policy. Registered services may be stopped. The scanner does not probe other devices, query Windows Update or install patches. Live advisories and schedules need host support.
