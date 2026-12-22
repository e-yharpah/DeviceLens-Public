<img src="assets/icon.png" width="88" alt="DeviceLens">

# DeviceLens 2.2.0

**[تحميل الحزمة الكاملة لويندوز · Download Windows Kit](https://github.com/e-yharpah/DeviceLens-Public/raw/refs/heads/main/DeviceLens-Windows-Kit.zip)**

**جديد في 2.2** افتح Panel.html لإدخال البرامج يدويًا أو اختيار برامج محددة من التقرير الموسّع. لا يرسل الملف البيانات تلقائيًا. عند ظهور partial راجع التحذيرات. قد يعرض التقرير الخدمات المسجّلة وإعدادات الجدار المحلية فقط إذا تعذر التحقق من الحالة الفعلية.

فك ضغط الحزمة الخارجية. استخدم DeviceLens.zip للإدخال اليدوي، أو شغّل Scan.cmd لفحص اختياري محلي. اختر 1 للنظام أو 2 لإضافة البرامج والخدمات ثم اكتب YES للتأكيد. راجع التقرير قبل إرفاقه بالمحادثة. لا ترفعه إلى GitHub.

**2.2** Open Panel.html to build a manual list or select individual applications from a full report offline. Copy the resulting request into your chat. PowerShell 7 on PATH is preferred. A partial report can show configured firewall settings and registered services instead of live status. Standalone scans and direct MCP calls were tested. The test host denied automatic MCP startup in Codex (Windows error 5). If inventory_windows is missing, use Scan.cmd and Panel.html. Do not disable security controls.

Extract the outer ZIP. Use DeviceLens.zip for manual mode or Scan.cmd for a one-time, opt-in local report. The included DeviceLens-Desktop.zip is an alternative for compatible Windows MCP hosts with Node.js 22+. [دليل التشغيل · Windows guide](windows/START-HERE.md)

SHA-256 for DeviceLens-Windows-Kit.zip

`dc5344eb3bebe3188c3e91b79ffb8e02e796dee248dbf82c14b9e711f1c09edf`

## Manual version · النسخة اليدوية

[Download the plugin ZIP · تحميل الإضافة](https://github.com/e-yharpah/DeviceLens-Public/raw/refs/heads/main/DeviceLens.zip)

راجع التنبيهات الأمنية حسب المنتج والإصدار بالعربية أو الإنجليزية. الاستخدام مجاني. ابدأ بأسماء البرامج أو أرفق تقريرًا بعد حذف البيانات الحساسة.

1. نزّل ملف **DeviceLens.zip** من الرابط أعلاه واحتفظ به مضغوطًا.
2. في ChatGPT على الويب افتح **Plugins** واختر **Add ZIP file** إذا كان متاحًا لحسابك. اختر الملف وراجع محتوياته وصلاحياته.
3. جرّب «راجع نشرات أمان Firefox وUbuntu 24.04 خلال آخر 30 يومًا. افصل النتائج المؤكدة عن التي تحتاج رقم الإصدار».

Free Arabic and English security advisory reviews. Download **DeviceLens.zip** above, then use **Plugins → Add ZIP file** in ChatGPT on the web where available. Select the ZIP without extracting it. This installs a copy. Update it manually when a new version is published. This repository does not provide one-click installation or guarantee directory approval.

Try “Review critical advisories for Firefox and Ubuntu 24.04. Cite vendor notices and flag uncertain version matches.”

Web research and scheduling require host support. The manual DeviceLens.zip contains no device scanner or background service. Local checks require a separately available compatible tool and explicit consent. No GitHub access is needed for advisory checks.

**الدعم علني. لا ترفق تقارير أو سجلات أو بيانات دخول.** Use fictional examples only in [public support issues](../../issues). [Privacy](PRIVACY.md) · [Terms](TERMS.md)

Published by the DeviceLens project through the repository owner.

SHA-256 for DeviceLens.zip

`cc99dbe3ce49fcda3ea9db3079dd9f8035f623103de4c3857d96f81f33614cba`
