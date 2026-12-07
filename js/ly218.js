/* LY218 OS 0.3 — ES5 JavaScript for legacy iOS Safari. */
(function () {
  var lang = "en";
  var noticeTimer = null;
  var storageKey = "ly218.preferences";
  var demoMode = false;
  function readPreferences() {
    try {
      var raw = window.localStorage.getItem(storageKey);
      if (raw) { return JSON.parse(raw); }
    } catch (ignore) {}
    return {};
  }
  function savePreferences() {
    try {
      window.localStorage.setItem(storageKey, JSON.stringify({
        language: lang,
        darkMode: document.body.className.indexOf("dark-mode") !== -1,
        demoMode: demoMode
      }));
    } catch (ignore) {
      showNotice(tr("Preferences could not be saved in this browser.","تعذر حفظ التفضيلات في هذا المتصفح."));
    }
  }
  var modules = {
    browser: { title:"LY218 Browser", code:"BROWSER" },
    pdf: { title:"PDF Reader", code:"DOCUMENTS" },
    files: { title:"Files", code:"FILES" },
    media: { title:"Media", code:"MEDIA" },
    cloud: { title:"LY218 Cloud", code:"CLOUD" },
    settings: { title:"Settings", code:"SETTINGS" },
    library: { title:"App Library", code:"LIBRARY" }, testlab: { title:"Device Test Lab", code:"TEST LAB" }
  };
  function byId(id) { return document.getElementById(id); }
  function tr(en, ar) { return lang === "ar" ? ar : en; }
  function setText(id, value) { var el = byId(id); if (el) { el.innerHTML = value; } }
  function updateClock() {
    var now = new Date(), h = now.getHours(), m = now.getMinutes();
    var hh = h < 10 ? "0" + h : "" + h, mm = m < 10 ? "0" + m : "" + m;
    setText("clock", hh + ":" + mm); setText("bigTime", hh + ":" + mm);
    var de = ["Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"];
    var da = ["الأحد","الإثنين","الثلاثاء","الأربعاء","الخميس","الجمعة","السبت"];
    var me = ["January","February","March","April","May","June","July","August","September","October","November","December"];
    var ma = ["يناير","فبراير","مارس","أبريل","مايو","يونيو","يوليو","أغسطس","سبتمبر","أكتوبر","نوفمبر","ديسمبر"];
    setText("dayName", lang === "ar" ? da[now.getDay()] : de[now.getDay()]);
    setText("dateLine", lang === "ar" ? now.getDate()+" "+ma[now.getMonth()]+" "+now.getFullYear() : de[now.getDay()]+", "+me[now.getMonth()]+" "+now.getDate()+", "+now.getFullYear());
  }
  function showNotice(message) {
    var box = byId("notice"); if (!box) { return; }
    box.innerHTML = message; box.style.display = "block";
    if (noticeTimer) { window.clearTimeout(noticeTimer); }
    noticeTimer = window.setTimeout(function () { box.style.display = "none"; }, 2800);
  }
  function setLanguage(next, shouldSave) {
    lang = next; document.documentElement.lang = lang; document.documentElement.dir = lang === "ar" ? "rtl" : "ltr";
    var nodes = document.querySelectorAll("[data-en]"), i, node, value;
    for (i = 0; i < nodes.length; i++) { node = nodes[i]; value = node.getAttribute("data-" + lang); if (value !== null) { node.innerHTML = value; } }
    setText("languageButton", lang === "en" ? "عربي" : "English"); updateClock();
    if (shouldSave !== false) { savePreferences(); }
    if (byId("moduleScreen").style.display !== "none" && currentModule) { renderModule(currentModule); }
  }
  var currentModule = null;
  function showHome() {
    currentModule = null; byId("homeScreen").style.display = "block"; byId("moduleScreen").style.display = "none";
  }
  function openModule(name) {
    currentModule = name; byId("homeScreen").style.display = "none"; byId("moduleScreen").style.display = "block";
    renderModule(name);
    window.scrollTo(0, 0);
  }
  function renderModule(name) {
    var data = modules[name] || modules.library;
    setText("moduleVersion", data.code);
    var html = "";
    if (name === "browser") {
      html = '<h2>'+tr("LY218 Browser","متصفح LY218")+'</h2><p>'+tr("A lightweight launchpad for websites. The iPad 2 still uses the original iOS 9 WebKit engine; this module does not replace it with a modern browser engine.","بوابة خفيفة لفتح المواقع. يظل iPad 2 معتمداً على محرك WebKit القديم في iOS 9؛ هذه الوحدة لا تستبدله بمحرك حديث.")+'</p><div class="module-card"><label>'+tr("Website address","عنوان الموقع")+'</label><input id="webAddress" class="module-input" type="url" placeholder="https://example.com" autocapitalize="off" autocorrect="off"><br><button id="openAddress" class="action-button" type="button">'+tr("Open website","فتح الموقع")+'</button><button id="searchWeb" class="action-button secondary-action" type="button">'+tr("Search web","البحث في الويب")+'</button></div><ul class="module-list"><li><a href="https://www.wikipedia.org/" target="_blank">Wikipedia</a></li><li><a href="https://www.google.com/" target="_blank">Google</a></li><li><a href="https://www.youtube.com/" target="_blank">YouTube</a></li></ul>';
    } else if (name === "pdf") {
      html = '<h2>PDF Reader</h2><p>'+tr("Use the iPad's built-in Safari or a compatible installed app to view PDF documents. A dedicated local PDF viewer is not implemented yet.","يمكنك استخدام Safari أو تطبيق مثبت ومتوافق لعرض ملفات PDF. قارئ PDF المحلي المخصص لم يُنفذ بعد.")+'</p><div class="module-card"><strong>'+tr("Next development step","الخطوة التطويرية التالية")+'</strong><p>'+tr("Add a document list and test file-opening behavior directly on iOS 9.3.5.","إضافة قائمة مستندات واختبار فتح الملفات فعلياً على iOS 9.3.5.")+'</p></div>';
    } else if (name === "files") {
      html = '<h2>'+tr("Files","الملفات")+'</h2><p>'+tr("This web home screen cannot browse the iPad filesystem like a native app. We will add only file access supported by iOS 9 Safari or an authorized native component.","واجهة الويب لا تستطيع تصفح ملفات النظام مثل التطبيق الأصلي. سنضيف فقط إمكانيات الملفات التي يدعمها Safari في iOS 9 أو مكوّناً أصلياً مصرحاً به.")+'</p><div class="module-card"><strong>'+tr("Planned","مخطط")+'</strong><p>'+tr("Local document hand-off, downloads list, and cloud imports where supported.","فتح المستندات والتنزيلات والاستيراد السحابي حسب الإمكانات المتاحة.")+'</p></div>';
    } else if (name === "media") {
      html = '<h2>'+tr("Media Center","مركز الوسائط")+'</h2><p>'+tr("A simple media dashboard is planned. Playback compatibility depends on the formats supported by iOS 9.3.5.","لوحة وسائط بسيطة قيد التخطيط. توافق التشغيل يعتمد على الصيغ التي يدعمها iOS 9.3.5.")+'</p><div class="module-card"><strong>'+tr("Compatibility first","التوافق أولاً")+'</strong><p>'+tr("We will test local audio and video formats on the actual iPad before adding controls.","سنختبر صيغ الصوت والفيديو المحلية على الجهاز نفسه قبل إضافة أدوات التحكم.")+'</p></div>';
    } else if (name === "cloud") {
      html = '<h2>LY218 Cloud</h2><p>'+tr("Cloud storage needs a secure service and account integration. No files are uploaded by this prototype.","التخزين السحابي يحتاج خدمة آمنة وربطاً بالحساب. هذا النموذج لا يرفع أي ملفات.")+'</p><div class="module-card"><strong>HTTPS</strong><p>'+tr("A secure server connection will be required for a future cloud module.","ستكون هناك حاجة إلى اتصال آمن بالخادم في وحدة التخزين المستقبلية.")+'</p></div>';
    } else if (name === "testlab") {
      html = renderTestLab();
    } else if (name === "settings") {
      html = '<h2>'+tr("Personalize LY218","تخصيص LY218")+'</h2><div class="setting-row"><span>'+tr("Language","اللغة")+'</span><button id="settingLanguage" class="action-button secondary-action" type="button">'+(lang === "en" ? "العربية" : "English")+'</button></div><div class="setting-row"><span>'+tr("Appearance","المظهر")+'</span><button id="themeButton" class="action-button secondary-action" type="button">'+tr("Toggle dark mode","تبديل الوضع الداكن")+'</button></div><div class="setting-row"><span>'+tr("Demo mode","الوضع التجريبي")+'</span><button id="demoModeButton" class="action-button secondary-action" type="button">'+tr("Toggle demo mode","تبديل الوضع التجريبي")+'</button></div><div class="setting-row"><span>'+tr("Device Test Lab","مختبر اختبار الجهاز")+'</span><button id="testLabButton" class="action-button" type="button">'+tr("Open tests","فتح الاختبارات")+'</button></div><div class="setting-row"><span>'+tr("Device profile","ملف الجهاز")+'</span><strong class="setting-value">iPad 2 · A1396</strong></div><div class="module-card"><p>'+tr("LY218 is a web-based interface, not a replacement for SpringBoard or iOS.","LY218 واجهة مبنية بتقنيات الويب وليست بديلاً عن SpringBoard أو نظام iOS.")+'</p></div>';
    } else {
      html = '<h2>'+tr("App Library","مكتبة التطبيقات")+'</h2><p>'+tr("Choose a module from the home screen. Modules will be enabled as they are implemented and tested.","اختر وحدة من الشاشة الرئيسية. ستُفعّل الوحدات بعد تنفيذها واختبارها.")+'</p>';
    }
    byId("moduleContent").innerHTML = html;
    bindModuleActions(name);
  }
  function bindModuleActions(name) {
    if (name === "browser") {
      byId("openAddress").onclick = function () {
        var address = byId("webAddress").value.replace(/^\s+|\s+$/g, "");
        if (!address) { showNotice(tr("Enter a website address first.","أدخل عنوان موقع أولاً.")); return; }
        if (!/^https?:\/\//i.test(address)) { address = "https://" + address; }
        window.open(address, "_blank");
      };
      byId("searchWeb").onclick = function () {
        var address = byId("webAddress").value.replace(/^\s+|\s+$/g, "");
        if (!address) { showNotice(tr("Type a search phrase in the address field.","اكتب عبارة البحث في خانة العنوان.")); return; }
        window.open("https://www.google.com/search?q=" + encodeURIComponent(address), "_blank");
      };
    }
    if (name === "settings") {
      byId("settingLanguage").onclick = function () { setLanguage(lang === "en" ? "ar" : "en"); };
      byId("themeButton").onclick = function () { document.body.className = document.body.className.indexOf("dark-mode") === -1 ? "dark-mode" : ""; savePreferences(); };
      byId("demoModeButton").onclick = function () { demoMode = !demoMode; savePreferences(); renderModule("settings"); showNotice(demoMode ? tr("Demo mode enabled.","تم تفعيل الوضع التجريبي.") : tr("Demo mode disabled.","تم إيقاف الوضع التجريبي.")); };
      byId("testLabButton").onclick = function () { openModule("testlab"); };
    }
  }
  function renderTestLab() {
    var ua = navigator.userAgent || 'Unavailable';
    var w = window.innerWidth || document.documentElement.clientWidth || 0;
    var h = window.innerHeight || document.documentElement.clientHeight || 0;
    var html = '<h2>'+tr("LY218 Device Test Lab","مختبر اختبار جهاز LY218")+'</h2><p>'+tr("Run these checks on the physical iPad. Browser detection alone cannot verify the device model.","نفّذ هذه الاختبارات على iPad نفسه. لا يمكن لتعرّف المتصفح وحده تأكيد طراز الجهاز.")+'</p>';
    html += '<div class="module-card"><strong>Browser environment</strong><p>Viewport: ' + w + ' × ' + h + ' px</p><p>Screen: ' + screen.width + ' × ' + screen.height + ' px</p><p>User agent: ' + String(ua).split('&').join('&amp;').split('<').join('&lt;') + '</p><p>Target device: NOT VERIFIED — test on iPad 2 A1396.</p></div>';
    html += '<div class="module-card"><strong>Manual checks</strong><p>Mark PASS only after checking this item on the iPad.</p>';
    var items = [['layout','Layout / viewport'],['touch','Touch navigation'],['rtl','Arabic RTL'],['ltr','English LTR'],['storage','Preference saving'],['orientation','Portrait / landscape']];
    var i, saved = {};
    try { saved = JSON.parse(localStorage.getItem('ly218.deviceTests') || '{}'); } catch (ignore) {}
    for (i = 0; i < items.length; i++) {
      html += '<div class="test-row"><strong>' + items[i][1] + '</strong> <span>' + (saved[items[i][0]] || 'NOT TESTED') + '</span> <button class="action-button" data-test="' + items[i][0] + '" data-result="PASS" type="button">PASS</button> <button class="action-button secondary-action" data-test="' + items[i][0] + '" data-result="FAIL" type="button">FAIL</button></div>';
    }
    html += '<button id="resetTests" class="action-button secondary-action" type="button">Reset results</button></div><div class="module-card"><strong>Prototype status</strong><p>Browser is a link/search launcher. PDF, Files, Media and Cloud remain prototypes.</p></div>';
    byId('moduleContent').innerHTML = html;
    var buttons = document.querySelectorAll('[data-test]');
    for (i = 0; i < buttons.length; i++) { buttons[i].onclick = function () { var key = this.getAttribute('data-test'); saved[key] = this.getAttribute('data-result'); try { localStorage.setItem('ly218.deviceTests', JSON.stringify(saved)); } catch (ignore) {} renderTestLab(); }; }
    byId('resetTests').onclick = function () { try { localStorage.removeItem('ly218.deviceTests'); } catch (ignore) {} renderTestLab(); };
  }
  function bindEvents() {
    var buttons = document.querySelectorAll("[data-app]"), i;
    for (i = 0; i < buttons.length; i++) { buttons[i].onclick = function () { openModule(this.getAttribute("data-app")); }; }
    byId("languageButton").onclick = function () { setLanguage(lang === "en" ? "ar" : "en"); };
    byId("allAppsButton").onclick = function () { openModule("library"); };
    byId("backButton").onclick = showHome;
    byId("homeButton").onclick = showHome;
  }
  function init() {
    var preferences = readPreferences();
    bindEvents();
    if (preferences.darkMode) { document.body.className = "dark-mode"; }
    demoMode = preferences.demoMode === true;
    if (demoMode) { document.body.className += " demo-mode"; }
    setLanguage(preferences.language === "ar" ? "ar" : "en", false);
    updateClock();
    window.setInterval(updateClock, 30000);
  }
  if (document.addEventListener) { document.addEventListener("DOMContentLoaded", init, false); } else { window.onload = init; }
}());
