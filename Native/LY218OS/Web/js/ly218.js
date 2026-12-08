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
if(name==="files"){html="<h2>"+tr("Files","الملفات")+"</h2><div class='files-toolbar'><button id='newFolder'>"+tr("＋ Folder","＋ مجلد")+"</button><button id='refreshFiles'>"+tr("Refresh","تحديث")+"</button></div><div id='filesPath' class='files-path'>LY218 Files</div><div id='filesList' class='files-list'>"+tr("Loading files…","جارٍ تحميل الملفات…")+"</div>";}
else if(name==="browser"){html="<h2>"+tr("Browser","المتصفح")+"</h2><p>"+tr("Enter a web address to open it in the system browser.","أدخل عنوان موقع لفتحه في متصفح النظام.")+"</p><div class='module-card'><input id='urlField' type='url' placeholder='https://example.com' style='width:70%;padding:12px'><button id='openURL'>"+tr("Open","فتح")+"</button></div>";}
else {var names={pdf:"PDF Reader",media:tr("Media","الوسائط"),cloud:"LY218 Cloud",settings:tr("Settings","الإعدادات")};html="<h2>"+(names[name]||name)+"</h2><p>"+tr("This module is not implemented yet. It will remain visibly marked as a placeholder until native functionality is completed and tested.","هذه الوحدة لم تنفذ بعد. ستظل موضحة كوحدة قيد التطوير حتى اكتمال الوظائف الأصلية واختبارها.")+"</p>";}
id("moduleContent").innerHTML=html;
if(name==="files"){
 var filePath="";
 function callFiles(action,data,done){window.LY218Native.request(action,data,function(result){if(done)done(result);});}
 function showFiles(){id("filesList").innerHTML=tr("Loading…","جارٍ التحميل…");callFiles("files.list",{path:filePath},function(result){
  if(!result.ok){id("filesList").textContent=result.error||tr("Unable to load files","تعذر تحميل الملفات");return;}
  var items=result.data.items||[];id("filesPath").textContent="LY218 Files"+(filePath?" / "+filePath:"");
  if(!items.length){id("filesList").textContent=tr("This folder is empty.","هذا المجلد فارغ.");return;}
  var out="";
  for(var i=0;i<items.length;i++){var item=items[i],path=filePath?filePath+"/"+item.name:item.name;
   out+="<div class='file-row'><button class='file-open' data-name='"+encodeURIComponent(item.name)+"' data-dir='"+(item.directory?"1":"0")+"'><span class='file-symbol'>"+(item.directory?"📁":"▤")+"</span><span><strong>"+escapeHTML(item.name)+"</strong><small>"+(item.directory?tr("Folder", "مجلد"):formatSize(item.size))+"</small></span></button><button class='file-actions' data-path='"+encodeURIComponent(path)+"' data-dir='"+(item.directory?"1":"0")+"'>•••</button></div>";
  }
  id("filesList").innerHTML=out;
  var opens=id("filesList").querySelectorAll(".file-open");for(var j=0;j<opens.length;j++)opens[j].onclick=function(){var n=decodeURIComponent(this.getAttribute("data-name"));if(this.getAttribute("data-dir")==="1"){filePath=filePath?filePath+"/"+n:n;showFiles();}else{notice(tr("File preview will be added in the next step.","معاينة الملفات ستضاف في المرحلة التالية."));}};
  var acts=id("filesList").querySelectorAll(".file-actions");for(var k=0;k<acts.length;k++)acts[k].onclick=function(){fileActions(decodeURIComponent(this.getAttribute("data-path")));};
 });}
 function escapeHTML(s){return String(s).replace(/[&<>"]/g,function(c){return {"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;"}[c];});}
 function formatSize(n){n=Number(n)||0;return n<1024?n+" B":(n/1024).toFixed(1)+" KB";}
 function fileActions(path){var choice=window.prompt(tr("Type: rename, duplicate, delete","اكتب: rename أو duplicate أو delete"));if(choice==="rename"){var name=window.prompt(tr("New name","الاسم الجديد"));if(name)callFiles("files.rename",{path:path,name:name},function(r){notice(r.ok?tr("Renamed","تم تغيير الاسم"):r.error);showFiles();});}else if(choice==="duplicate"){callFiles("files.duplicate",{path:path},function(r){notice(r.ok?tr("Duplicated","تم النسخ"):r.error);showFiles();});}else if(choice==="delete"&&window.confirm(tr("Delete this item?","هل تريد حذف هذا العنصر؟"))){callFiles("files.delete",{path:path},function(r){notice(r.ok?tr("Deleted","تم الحذف"):r.error);showFiles();});}}
 id("newFolder").onclick=function(){var name=window.prompt(tr("Folder name","اسم المجلد"));if(name)callFiles("files.createFolder",{path:filePath,name:name},function(r){notice(r.ok?tr("Folder created","تم إنشاء المجلد"):r.error);showFiles();});};
 id("refreshFiles").onclick=showFiles;showFiles();
}
if(name==="browser")id("openURL").onclick=function(){var v=id("urlField").value.replace(/^\s+|\s+$/g,"");if(!v)return;if(!/^https?:\/\//i.test(v))v="https://"+v;window.location.href=v;};
}
function language(){lang=lang==="en"?"ar":"en";document.documentElement.lang=lang;document.documentElement.dir=lang==="ar"?"rtl":"ltr";var a=document.querySelectorAll("[data-en]");for(var i=0;i<a.length;i++)a[i].innerHTML=a[i].getAttribute("data-"+lang);id("languageButton").textContent=lang==="en"?"عربي":"English";clock();if(current)openModule(current)}
document.addEventListener("DOMContentLoaded",function(){var b=document.querySelectorAll("[data-app]");for(var i=0;i<b.length;i++)b[i].onclick=function(){openModule(this.getAttribute("data-app"))};id("backButton").onclick=home;id("languageButton").onclick=language;clock();setInterval(clock,30000);});
})();