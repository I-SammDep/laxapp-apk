#!/bin/bash
# LexApp Movil - genera el proyecto Android completo. Se ejecuta en GitHub Actions.
set -e
mkdir -p app/src/main/java/com/lex/haxapp app/src/main/assets
cat > settings.gradle <<'EOF'
pluginManagement{repositories{google();mavenCentral();gradlePluginPortal()}}
dependencyResolutionManagement{repositories{google();mavenCentral()}}
include ':app'
EOF
cat > build.gradle <<'EOF'
plugins{id 'com.android.application' version '8.5.2' apply false}
EOF
printf 'android.useAndroidX=true\norg.gradle.jvmargs=-Xmx2g\n' > gradle.properties
cat > app/build.gradle <<'EOF'
plugins{id 'com.android.application'}
android{
 namespace 'com.lex.haxapp'
 compileSdk 34
 defaultConfig{applicationId 'com.lex.haxapp';minSdk 24;targetSdk 34;versionCode 1;versionName '1.0'}
 compileOptions{sourceCompatibility JavaVersion.VERSION_17;targetCompatibility JavaVersion.VERSION_17}
}
dependencies{implementation 'androidx.webkit:webkit:1.11.0'}
EOF
cat > app/src/main/AndroidManifest.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
 <uses-permission android:name="android.permission.INTERNET"/>
 <application android:label="LexApp" android:usesCleartextTraffic="false"
  android:theme="@android:style/Theme.DeviceDefault.NoActionBar.Fullscreen">
  <activity android:name=".MainActivity" android:exported="true"
   android:screenOrientation="sensorLandscape"
   android:configChanges="orientation|screenSize|keyboardHidden|smallestScreenSize|screenLayout"
   android:windowSoftInputMode="adjustPan">
   <intent-filter><action android:name="android.intent.action.MAIN"/><category android:name="android.intent.category.LAUNCHER"/></intent-filter>
  </activity>
 </application>
</manifest>
EOF
cat > app/src/main/java/com/lex/haxapp/MainActivity.java <<'EOF'
package com.lex.haxapp;
import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.view.WindowManager;
import android.webkit.*;
import androidx.webkit.WebViewCompat;
import androidx.webkit.WebViewFeature;
import java.io.*;
import java.util.*;
public class MainActivity extends Activity {
  WebView w;
  @Override protected void onCreate(Bundle b) {
    super.onCreate(b);
    getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
    WindowManager.LayoutParams p = getWindow().getAttributes();
    p.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
    w = new WebView(this);
    setContentView(w);
    WebSettings s = w.getSettings();
    s.setJavaScriptEnabled(true);
    s.setDomStorageEnabled(true);
    s.setMediaPlaybackRequiresUserGesture(false);
    w.setWebViewClient(new WebViewClient());
    w.setWebChromeClient(new WebChromeClient());
    try {
      InputStream in = getAssets().open("overlay.js");
      ByteArrayOutputStream o = new ByteArrayOutputStream();
      byte[] buf = new byte[8192]; int n;
      while ((n = in.read(buf)) > 0) o.write(buf, 0, n);
      String js = o.toString("UTF-8");
      if (WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
        WebViewCompat.addDocumentStartJavaScript(w, js, new HashSet<>(Arrays.asList("https://*.haxball.com")));
      }
    } catch (Exception e) {}
    w.loadUrl("https://www.haxball.com/play");
  }
  @Override public void onWindowFocusChanged(boolean f) {
    super.onWindowFocusChanged(f);
    if (f) getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
  }
  @Override public void onBackPressed() {}
  @Override protected void onPause() { super.onPause(); w.onPause(); }
  @Override protected void onResume() { super.onResume(); w.onResume(); }
}
EOF
cat > app/src/main/assets/overlay.js <<'EOF'
(function(){
if((window.top===window&&location.hostname==='www.haxball.com')||window.__lex)return;window.__lex=1;
var P='lex_',L=localStorage;
function g(k,d){try{var v=JSON.parse(L.getItem(P+k));return v==null?d:v}catch(e){return d}}
function sv(k,v){L.setItem(P+k,JSON.stringify(v))}
var c=Object.assign({mode:'float',js:150,ks:100,op:.55,res:1,fx:.14,fy:.68,kx:.88,ky:.68},g('cfg',{}));
if(c.res!=1){var d0=window.devicePixelRatio;Object.defineProperty(window,'devicePixelRatio',{get:function(){return d0*c.res}})}
var held={},logs=[],$=function(i){return document.getElementById(i)};
function esc(t){return String(t).replace(/[&<>"]/g,function(m){return '&#'+m.charCodeAt(0)+';'})}
function kev(t,k,tg){var e=new KeyboardEvent(t,{bubbles:true,cancelable:true});Object.defineProperty(e,'keyCode',{get:function(){return k}});Object.defineProperty(e,'which',{get:function(){return k}});(tg||document).dispatchEvent(e)}
function hold(k,on){if(!!held[k]!==on){held[k]=on;kev(on?'keydown':'keyup',k)}}
new MutationObserver(function(ms){ms.forEach(function(m){m.addedNodes.forEach(function(n){var p=n.parentNode;if(n.nodeType==1&&p&&p.getAttribute&&p.getAttribute('data-hook')=='log'){logs.push(n.textContent);if(logs.length>400)logs.shift();if($('lxp')&&$('lxp').style.display=='block')rl()}})})}).observe(document.documentElement,{childList:true,subtree:true});
function rl(){var e=$('lxlog');e.innerHTML=logs.map(esc).join('<br>');e.scrollTop=1e9}
function init(){
var st=document.createElement('style');
st.textContent='#lx *{box-sizing:border-box;font-family:sans-serif}#lx .b{position:fixed;border-radius:50%;z-index:99998}#lx .t{position:fixed;z-index:99999;background:#000a;color:#fff;border:0;border-radius:8px;padding:8px 11px;font-size:16px}#lx .p{position:fixed;z-index:99999;inset:5% 10%;background:#101c14f5;color:#fff;border:2px solid #1f9d55;border-radius:12px;padding:10px;overflow:auto;display:none;font-size:14px}#lx .p input,#lx .p select,#lx .p button{background:#1b2e22;color:#fff;border:1px solid #1f9d55;border-radius:6px;padding:6px;margin:2px;font-size:14px}#lx .p label{display:block;margin:4px 0}';
document.head.appendChild(st);
var r=document.createElement('div');r.id='lx';
r.innerHTML='<div class="b" id="lxk" style="background:#1f9d55;display:none;touch-action:none"><div style="position:absolute;inset:0;display:flex;align-items:center;justify-content:center;font-size:28px">⚽</div></div>'
+'<div id="lxz" style="position:fixed;z-index:99997;touch-action:none;display:none"></div>'
+'<div class="b" id="lxb" style="display:none;background:#ffffff33;border:2px solid #ffffff66;pointer-events:none"><div id="lxn" style="position:absolute;border-radius:50%;background:#ffffffaa"></div></div>'
+'<button class="t" id="lxg" style="top:4px;right:4px">⚙</button><button class="t" id="lxc" style="top:4px;right:58px">💬</button>'
+'<div class="p" id="lxp"><div><button data-t="0">Ajustes</button><button data-t="1">Perfiles</button><button data-t="2">Chat</button><button id="lxx" style="float:right">✕</button></div><div id="s0"></div><div id="s1" style="display:none"></div><div id="s2" style="display:none"></div></div>';
document.body.appendChild(r);
var K=$('lxk'),Z=$('lxz'),B=$('lxb'),N=$('lxn'),Pn=$('lxp');
function rng(l,k,a,b,s){return '<label>'+l+': <span id="v_'+k+'">'+c[k]+'</span><input type="range" data-k="'+k+'" min="'+a+'" max="'+b+'" step="'+s+'" value="'+c[k]+'" style="width:100%"></label>'}
$('s0').innerHTML='<label>Joystick: <select data-k="mode"><option value="float">Flotante</option><option value="fixed">Fijo</option></select></label>'+rng('Tamaño joystick','js',90,300,5)+rng('Tamaño patada','ks',60,220,5)+rng('Opacidad','op',.1,1,.05)+rng('Joystick X (fijo)','fx',0,1,.01)+rng('Joystick Y (fijo)','fy',0,1,.01)+rng('Patada X','kx',0,1,.01)+rng('Patada Y','ky',0,1,.01)+'<label>Resolución (menos = más rendimiento, reinicia): <select data-k="res"><option value="1">100%</option><option value="0.75">75%</option><option value="0.5">50%</option></select></label>';
$('s0').querySelector('[data-k=mode]').value=c.mode;$('s0').querySelector('[data-k=res]').value=String(c.res);
$('s1').innerHTML='<div>Nick <input id="lxnk"> Auth <input id="lxau" style="width:55%"></div><div>Nombre del perfil <input id="lxpn"><button id="lxcur">Cargar actual</button><button id="lxsv">Guardar</button></div><div id="lxl"></div>';
$('s2').innerHTML='<div id="lxlog" style="height:45vh;overflow:auto;background:#0006;padding:4px;word-break:break-word"></div><div style="display:flex"><input id="lxin" style="flex:1" placeholder="Mensaje"><button id="lxsd">Enviar</button></div>';
function lay(){var W=innerWidth,H=innerHeight;
K.style.width=K.style.height=c.ks+'px';K.style.left=(c.kx*W-c.ks/2)+'px';K.style.top=(c.ky*H-c.ks/2)+'px';K.style.opacity=c.op;
B.style.width=B.style.height=c.js+'px';B.style.opacity=c.op;
N.style.width=N.style.height=c.js*.4+'px';N.style.left=N.style.top=c.js*.3+'px';
if(c.mode=='fixed'){var l=c.fx*W-c.js/2,t=c.fy*H-c.js/2;B.style.left=l+'px';B.style.top=t+'px';Z.style.left=l+'px';Z.style.top=t+'px';Z.style.width=Z.style.height=c.js+'px'}
else{Z.style.left='0';Z.style.top=(H*.22)+'px';Z.style.width=(W*.45)+'px';Z.style.height=(H*.78)+'px'}}
lay();addEventListener('resize',lay);
var tid=null,ox=0,oy=0;
function mv(t){var dx=t.clientX-ox,dy=t.clientY-oy,rr=c.js/2,d=Math.sqrt(dx*dx+dy*dy);if(d>rr){dx*=rr/d;dy*=rr/d}
N.style.left=(c.js*.3+dx)+'px';N.style.top=(c.js*.3+dy)+'px';var z=rr*.25;hold(37,dx<-z);hold(39,dx>z);hold(38,dy<-z);hold(40,dy>z)}
function end(){tid=null;[37,38,39,40].forEach(function(k){hold(k,false)});N.style.left=N.style.top=c.js*.3+'px';if(c.mode=='float')B.style.display='none'}
var O={passive:false};
Z.addEventListener('touchstart',function(e){e.preventDefault();if(tid!=null)return;var t=e.changedTouches[0];tid=t.identifier;
if(c.mode=='float'){ox=t.clientX;oy=t.clientY;B.style.left=(ox-c.js/2)+'px';B.style.top=(oy-c.js/2)+'px';B.style.display='block'}
else{var q=B.getBoundingClientRect();ox=q.left+q.width/2;oy=q.top+q.height/2}mv(t)},O);
Z.addEventListener('touchmove',function(e){e.preventDefault();for(var i=0;i<e.changedTouches.length;i++)if(e.changedTouches[i].identifier==tid)mv(e.changedTouches[i])},O);
function te(e){e.preventDefault();for(var i=0;i<e.changedTouches.length;i++)if(e.changedTouches[i].identifier==tid)end()}
Z.addEventListener('touchend',te,O);Z.addEventListener('touchcancel',te,O);
K.addEventListener('touchstart',function(e){e.preventDefault();hold(88,true)},O);
K.addEventListener('touchend',function(e){e.preventDefault();hold(88,false)},O);
K.addEventListener('touchcancel',function(e){hold(88,false)},O);
setInterval(function(){if(!r.isConnected&&document.body)document.body.appendChild(r);if(!st.isConnected&&document.head)document.head.appendChild(st);var cv=document.querySelector('canvas'),p=!!(cv&&cv.getClientRects().length>0);
K.style.display=Z.style.display=p?'block':'none';
B.style.display=p&&(c.mode=='fixed'||tid!=null)?'block':'none';
if(!p&&tid!=null)end()},500);
function tab(i){for(var j=0;j<3;j++)$('s'+j).style.display=j==i?'block':'none';if(i==1)rp();if(i==2)rl()}
function open(i){Pn.style.display='block';tab(i)}
$('lxg').onclick=function(){Pn.style.display=Pn.style.display=='block'?'none':'block';if(Pn.style.display=='block')tab(0)};
$('lxc').onclick=function(){open(2)};$('lxx').onclick=function(){Pn.style.display='none'};
Pn.querySelectorAll('[data-t]').forEach(function(b){b.onclick=function(){tab(+b.dataset.t)}});
$('s0').addEventListener('input',function(e){var k=e.target.dataset.k;if(!k)return;var v=e.target.value;c[k]=k=='mode'?v:parseFloat(v);sv('cfg',c);var sp=$('v_'+k);if(sp)sp.textContent=v;lay();if(k=='res')location.reload()});
function rp(){var a=g('prof',[]);$('lxl').innerHTML=a.length?a.map(function(p,i){return '<div>'+esc(p.n)+' ('+esc(p.k)+') <button data-u="'+i+'">Usar</button><button data-d="'+i+'">✕</button></div>'}).join(''):'Sin perfiles guardados'}
$('lxcur').onclick=function(){$('lxau').value=L.getItem('player_auth_key')||'';$('lxnk').value=L.getItem('player_name')||''};
$('lxsv').onclick=function(){var n=$('lxpn').value.trim()||$('lxnk').value||'Perfil';var a=g('prof',[]);a.push({n:n,k:$('lxnk').value,a:$('lxau').value});sv('prof',a);rp()};
$('lxl').addEventListener('click',function(e){var a=g('prof',[]),u=e.target.dataset.u,d=e.target.dataset.d;
if(u!=null){L.setItem('player_auth_key',a[u].a);L.setItem('player_name',a[u].k);location.reload()}
if(d!=null){a.splice(d,1);sv('prof',a);rp()}});
function send(){var t=$('lxin').value;if(!t)return;var i=document.querySelector('[data-hook=input]');
if(i){i.focus();i.value=t;kev('keydown',13,i)}$('lxin').value='';$('lxin').focus()}
$('lxsd').onclick=send;$('lxin').onkeydown=function(e){if(e.key=='Enter')send()};
}
document.readyState=='loading'?document.addEventListener('DOMContentLoaded',init):init();
})();
EOF
