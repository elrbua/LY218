/* Native bridge: only explicit, validated Objective-C actions are accepted. */
window.LY218Native = (function () {
  var sequence = 0, callbacks = {};
  function request(action, data, callback) {
    var requestId = "ly218-" + (++sequence);
    if (callback) callbacks[requestId] = callback;
    if (!window.webkit || !window.webkit.messageHandlers || !window.webkit.messageHandlers.ly218) {
      if (callback) callback({ok:false,error:"native_bridge_unavailable"});
      return requestId;
    }
    window.webkit.messageHandlers.ly218.postMessage({action:action,requestId:requestId,data:data || {}});
    return requestId;
  }
  function receive(response) {
    if (!response || !response.requestId) return;
    var callback = callbacks[response.requestId];
    if (callback) { delete callbacks[response.requestId]; callback(response); }
  }
  return {request:request,_receive:receive};
}());

(function(){
var lang="en",current=null;
function id(x){return document.getElementById(x)}
function tr(en,ar){return lang==="ar"?ar:en}
function notice(s){var n=id("notice");n.textContent=s;n.style.display="block";setTimeout(function(){n.style.display="none"},2600)}
function clock(){var d=new Date(),h=("0"+d.getHours()).slice(-2),m=("0"+d.getMinutes()).slice(-2);id("clock").textContent=h+":"+m;id("dateLine").textContent=d.toLocaleDateString(lang==="ar"?"ar":"en",{weekday:"long",year:"numeric",month:"long",day:"numeric"})}
function home(){current=null;id("homeScreen").hidden=false;id("moduleScreen").hidden=true}
function openModule(name){current=name;id("homeScreen").hidden=true;id("moduleScreen").hidden=false;var html="";
if(name==="files"){html="<h2>"+tr("Files","الملفات")+"</h2><p>"+tr("Files are accessed through the protected native Objective-C bridge. The file service is being connected; no filesystem access is exposed directly to JavaScript yet.","يتم الوصول إلى الملفات عبر جسر Objective-C الأصلي المحمي. يجري ربط خدمة الملفات؛ ولا يوجد وصول مباشر من JavaScript إلى نظام الملفات.")+"</p><div class='module-card'><strong>"+tr("Native Files module","وحدة الملفات الأصلية")+"</strong><p>"+tr("The next implementation step connects listing, import and folder operations.","الخطوة التالية هي ربط عرض الملفات والاستيراد وإدارة المجلدات.")+"</p></div>";}
else if(name==="browser"){html="<h2>"+tr("Browser","المتصفح")+"</h2><p>"+tr("Enter a web address to open it in the system browser.","أدخل عنوان موقع لفتحه في متصفح النظام.")+"</p><div class='module-card'><input id='urlField' type='url' placeholder='https://example.com' style='width:70%;padding:12px'><button id='openURL'>"+tr("Open","فتح")+"</button></div>";}
else {var names={pdf:"PDF Reader",media:tr("Media","الوسائط"),cloud:"LY218 Cloud",settings:tr("Settings","الإعدادات")};html="<h2>"+(names[name]||name)+"</h2><p>"+tr("This module is not implemented yet. It will remain visibly marked as a placeholder until native functionality is completed and tested.","هذه الوحدة لم تنفذ بعد. ستظل موضحة كوحدة قيد التطوير حتى اكتمال الوظائف الأصلية واختبارها.")+"</p>";}
id("moduleContent").innerHTML=html;
if(name==="browser")id("openURL").onclick=function(){var v=id("urlField").value.replace(/^\s+|\s+$/g,"");if(!v)return;if(!/^https?:\/\//i.test(v))v="https://"+v;window.location.href=v;};
}
function language(){lang=lang==="en"?"ar":"en";document.documentElement.lang=lang;document.documentElement.dir=lang==="ar"?"rtl":"ltr";var a=document.querySelectorAll("[data-en]");for(var i=0;i<a.length;i++)a[i].innerHTML=a[i].getAttribute("data-"+lang);id("languageButton").textContent=lang==="en"?"عربي":"English";clock();if(current)openModule(current)}
document.addEventListener("DOMContentLoaded",function(){var b=document.querySelectorAll("[data-app]");for(var i=0;i<b.length;i++)b[i].onclick=function(){openModule(this.getAttribute("data-app"))};id("backButton").onclick=home;id("languageButton").onclick=language;clock();setInterval(clock,30000);});
})();