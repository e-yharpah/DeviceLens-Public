# DeviceLens • Windows

**الفحص اختياري.** فك ضغط الحزمة الخارجية أولًا. استخدم طريقة واحدة فقط من الطرق التالية.

1. للاستخدام اليدوي، استورد DeviceLens.zip كما هو إذا كان خيار Add ZIP file متاحًا، ثم اكتب أسماء الأنظمة. لا تشغّل أي ملفات أخرى.
2. للفحص المحلي على ويندوز شغّل Scan.cmd بعد مراجعة الملفين Scan.cmd وScan.ps1. اختر 1 للنظام أو 2 للفحص الموسع. راجع البيانات المطلوبة ثم اكتب YES لتأكيد فحص واحد. أي إجابة أخرى تلغي العملية. سيظهر مسار تقرير JSON في مجلد التقارير بجوار الأداة. افتحه واحذف أي معلومات حساسة ثم أرفقه في المحادثة فقط إن أردت. لا ترفعه إلى GitHub. شغّل من مجلد محلي غير متزامن وقابل للكتابة. احذف التقرير عند الانتهاء.
3. للفحص من داخل تطبيق يدعم إضافات MCP المحلية على ويندوز مع Node.js 22 أو أحدث، استورد DeviceLens-Desktop.zip بدلًا من النسخة العادية. اطلب «اعرض خيارات الفحص». إذا لم تظهر الأداة متصلة، استخدم الطريقة الثانية. لا تحتاج Node.js للطريقة الثانية.

النطاق الأساسي يشمل إصدار ويندوز ونوع الاتصال وحالة جدار الحماية. الموسع يضيف أسماء التطبيقات المكتبية المسجلة وإصداراتها وأسماء الخدمات النشطة. راجع الأسماء فقد تتضمن بيانات تخصك. لا يفحص أجهزة أخرى أو منافذ ولا يثبت تحديثات. قد تمنع سياسة المؤسسة تشغيل PowerShell. لا تغيّرها لتشغيل الأداة. الحقل failed يبيّن الأجزاء التي لم تنجح.

## Windows quick start

Extract the outer ZIP to a writable, non-synced local folder. Pick one mode.

- Manual: import DeviceLens.zip where supported. No scan is required.
- Local: review Scan.cmd and Scan.ps1, run Scan.cmd, select 1 or 2 and type YES to confirm once. Review and redact the timestamped JSON under reports before attaching it to chat. Delete it when finished. No automatic upload. Respect PowerShell policy.
- Integrated: use DeviceLens-Desktop.zip instead of the manual ZIP in a compatible Windows local MCP host with Node.js 22+ on PATH. Ask for scan options. A confirmed call returns the inventory to the chat. Use local mode if the tool is unavailable.

System mode reads Windows build, connection category and firewall status. Full adds registered desktop apps and running service names. Names may contain private details. No remote probing, persistence or patch installation. Check failed for missing data. Never post reports in GitHub Issues.