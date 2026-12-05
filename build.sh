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
var c=Object.assign({mode:'float',js:150,ks:100,op:.55,res:1,mj:4,mk:4,mb:6,chat:0,ms:1},g('cfg',{}));
if(c.res!=1){var d0=window.devicePixelRatio;Object.defineProperty(window,'devicePixelRatio',{get:function(){return d0*c.res}})}
var held={},KC={KeyW:87,KeyA:65,KeyS:83,KeyD:68,KeyX:88},$=function(i){return document.getElementById(i)},Q=function(s){return document.querySelector(s)},H=function(h){return Q('[data-hook="'+h+'"]')};
function esc(t){return String(t).replace(/[&<>"]/g,function(m){return '&#'+m.charCodeAt(0)+';'})}
function after(a,b){a.parentNode.insertBefore(b,a.nextSibling)}
function hold(code,on){if(!!held[code]===on)return;held[code]=on;
var e=new KeyboardEvent(on?'keydown':'keyup',{code:code,key:code.slice(-1).toLowerCase(),bubbles:true,cancelable:true});
try{Object.defineProperty(e,'keyCode',{get:function(){return KC[code]}});Object.defineProperty(e,'which',{get:function(){return KC[code]}})}catch(x){}
document.dispatchEvent(e)}
function init(){
var prev=false,tid=null,ox=0,oy=0,dR='',dG='',ld=0;
var st=document.createElement('style');
st.textContent='.room-view,.roomlist-view{height:100%;margin-top:0}.settings-view{width:100%;max-height:none}body{background:#1a2125}thead tr{display:table-row!important}#lx *{box-sizing:border-box;font-family:inherit}#lx .b{position:fixed;border-radius:50%;z-index:100001}#lx button,#lx select,#lx input{background:#244c6e;color:#fff;border:1px solid #3b6f9c;border-radius:5px;padding:7px 10px;margin:3px;font-size:15px}#lxp{position:fixed;left:0;top:0;width:100%;height:52vh;z-index:99999;background:#1a2125;color:#fff;overflow:auto;padding:10px 18px;border-bottom:3px solid #c13535;display:none;font-size:15px}#lxp h1{text-align:center;margin:0 0 6px;font-size:22px}#lxp label{display:block;margin:5px 0}#lxx{position:absolute;top:6px;right:8px}#lxu{position:fixed;left:50%;top:30%;transform:translateX(-50%);z-index:100002;background:#1a2125;border:2px solid #c13535;border-radius:8px;padding:14px;color:#fff;display:none}';
document.head.appendChild(st);
var sc=document.createElement('style');document.head.appendChild(sc);
var r=document.createElement('div');r.id='lx';
r.innerHTML='<div class="b" id="lxk" style="background:#1f9d55;display:none;touch-action:none"><div style="position:absolute;inset:0;display:flex;align-items:center;justify-content:center;font-size:28px">⚽</div></div>'
+'<div id="lxz" style="position:fixed;z-index:99997;touch-action:none;display:none"></div>'
+'<div class="b" id="lxb" style="display:none;background:#ffffff33;border:2px solid #ffffff66;pointer-events:none"><div id="lxn" style="position:absolute;border-radius:50%;background:#ffffffaa"></div></div>'
+'<div id="lxp"><h1>LexApp</h1><button id="lxx">Back</button><div><button data-t="0">Controles</button><button data-t="1">Perfiles</button><button data-t="2">Diagnóstico</button></div><div id="s0"></div><div id="s1" style="display:none"></div><div id="s2" style="display:none"></div></div>'
+'<div id="lxu"><div>Pega el link de la sala (o su código):</div><input id="lxui" style="width:70vw"><div><button id="lxug">Entrar</button><button id="lxuc">Cancelar</button></div></div>';
document.body.appendChild(r);
var K=$('lxk'),Z=$('lxz'),B=$('lxb'),N=$('lxn'),Pn=$('lxp'),U=$('lxu');
function rng(l,k,a,b,s){return '<label>'+l+': <span id="v_'+k+'">'+c[k]+'</span><input type="range" data-k="'+k+'" min="'+a+'" max="'+b+'" step="'+s+'" value="'+c[k]+'" style="width:100%"></label>'}
$('s0').innerHTML='<label>Joystick: <select data-k="mode"><option value="float">Flotante</option><option value="fixed">Fijo</option></select></label>'+rng('Tamaño joystick','js',90,300,5)+rng('Tamaño patada','ks',60,220,5)+rng('Opacidad','op',.1,1,.05)+rng('Margen joystick (lateral, %)','mj',0,30,.5)+rng('Margen patada (lateral, %)','mk',0,30,.5)+rng('Margen inferior (%)','mb',0,40,.5)+rng('Escala del menú de sala','ms',.8,1.6,.05)+'<label>Chat: <select data-k="chat"><option value="0">Compacto (recomendado)</option><option value="1">Oculto durante la partida</option><option value="2">Oculto siempre</option><option value="3">Normal (original)</option></select></label>'+'<label>Resolución (menos = más rendimiento, reinicia): <select data-k="res"><option value="1">100%</option><option value="0.75">75%</option><option value="0.5">50%</option></select></label>';
$('s0').querySelector('[data-k=mode]').value=c.mode;$('s0').querySelector('[data-k=res]').value=String(c.res);$('s0').querySelector('[data-k=chat]').value=String(c.chat);
$('s1').innerHTML='<div>Nick <input id="lxnk"> Auth <input id="lxau" style="width:50%"></div><div>Nombre del perfil <input id="lxpn"><button id="lxcur">Cargar actual</button><button id="lxsv">Guardar</button></div><div id="lxl"></div>';
function ac(){var t='.lx-lobby .room-view{overflow-y:auto!important}.lx-lobby .room-view>.container{height:auto!important;min-height:500px!important;max-height:none!important;zoom:'+c.ms+'}.lx-lobby .room-view button{min-height:38px}.player-list-item,.drag,[draggable="true"]{touch-action:none}.drag{position:relative}.drag::after{content:"";position:absolute;left:-30px;right:-30px;top:-18px;bottom:-18px}';
if(c.chat!=3)t+='.lx-lobby .chatbox-view{max-height:26vh!important;font-size:.85rem}';
if(c.chat==1)t+='.lx-play .chatbox-view{display:none!important}';
if(c.chat==2)t+='.chatbox-view{display:none!important}';
sc.textContent=t}
$('s2').innerHTML='<div>Entra a una sala (con los menús abiertos) y vuelve aquí. Pulsa Copiar y pega el texto en el chat con Claude. <button id="lxdc">Copiar</button></div><textarea id="lxdt" readonly style="width:100%;height:30vh;background:#0e1316;color:#9fd;font:11px monospace"></textarea>';
$('lxdc').onclick=function(){var t=$('lxdt');t.select();try{navigator.clipboard.writeText(t.value)}catch(e){document.execCommand('copy')}};
function dump(el,d){if(d>9)return'';var cl=(typeof el.className=='string'&&el.className.trim())?'.'+el.className.trim().replace(/\s+/g,'.'):'',h=el.getAttribute('data-hook');var s2=' '.repeat(d)+el.tagName.toLowerCase()+cl+(h?'[h='+h+']':'')+(el.draggable?'[draggable]':'')+'\n';for(var i=0;i<el.children.length&&i<7;i++)s2+=dump(el.children[i],d+1);return s2}
function lay(){var W=innerWidth,Hh=innerHeight,bt=c.mb/100*Hh,jl=c.mj/100*W;
K.style.width=K.style.height=c.ks+'px';K.style.left=(W-c.mk/100*W-c.ks)+'px';K.style.top=(Hh-bt-c.ks)+'px';K.style.opacity=c.op;
B.style.width=B.style.height=c.js+'px';B.style.opacity=c.op;
N.style.width=N.style.height=c.js*.4+'px';N.style.left=N.style.top=c.js*.3+'px';
var t=Hh-bt-c.js;
if(tid==null){B.style.left=jl+'px';B.style.top=t+'px'}
if(c.mode=='fixed'){Z.style.left=jl+'px';Z.style.top=t+'px';Z.style.width=Z.style.height=c.js+'px'}
else{Z.style.left='0';Z.style.top=(Hh*.26)+'px';Z.style.width=(W*.45)+'px';Z.style.height=(Hh*.62)+'px'}}
ac();
lay();addEventListener('resize',lay);
function mv(t){var dx=t.clientX-ox,dy=t.clientY-oy,rr=c.js/2,d=Math.sqrt(dx*dx+dy*dy);if(d>rr){dx*=rr/d;dy*=rr/d}
N.style.left=(c.js*.3+dx)+'px';N.style.top=(c.js*.3+dy)+'px';var z=rr*.25;hold('KeyA',dx<-z);hold('KeyD',dx>z);hold('KeyW',dy<-z);hold('KeyS',dy>z)}
function end(){tid=null;['KeyW','KeyA','KeyS','KeyD'].forEach(function(k){hold(k,false)});N.style.left=N.style.top=c.js*.3+'px';if(c.mode=='float'&&!prev)B.style.display='none';lay()}
var O={passive:false};
Z.addEventListener('touchstart',function(e){e.preventDefault();if(tid!=null)return;var t=e.changedTouches[0];tid=t.identifier;
if(c.mode=='float'){ox=t.clientX;oy=t.clientY;B.style.left=(ox-c.js/2)+'px';B.style.top=(oy-c.js/2)+'px';B.style.display='block'}
else{var q=B.getBoundingClientRect();ox=q.left+q.width/2;oy=q.top+q.height/2}mv(t)},O);
Z.addEventListener('touchmove',function(e){e.preventDefault();for(var i=0;i<e.changedTouches.length;i++)if(e.changedTouches[i].identifier==tid)mv(e.changedTouches[i])},O);
function te(e){e.preventDefault();for(var i=0;i<e.changedTouches.length;i++)if(e.changedTouches[i].identifier==tid)end()}
Z.addEventListener('touchend',te,O);Z.addEventListener('touchcancel',te,O);
K.addEventListener('touchstart',function(e){e.preventDefault();hold('KeyX',true)},O);
K.addEventListener('touchend',function(e){e.preventDefault();hold('KeyX',false)},O);
K.addEventListener('touchcancel',function(){hold('KeyX',false)},O);
function tab(i){for(var j=0;j<3;j++)$('s'+j).style.display=j==i?'block':'none';if(i==1)rp();if(i==2)$('lxdt').value=(dR||'(entra primero a una sala y vuelve aquí)')+'\n---GAME---\n'+(dG||'')}
function openP(){Pn.style.display='block';prev=true;lay();tab(0)}
$('lxx').onclick=function(){Pn.style.display='none';prev=false};
Pn.querySelectorAll('[data-t]').forEach(function(b){b.onclick=function(){tab(+b.dataset.t)}});
$('s0').addEventListener('input',function(e){var k=e.target.dataset.k;if(!k)return;var v=e.target.value;c[k]=k=='mode'?v:parseFloat(v);sv('cfg',c);var sp=$('v_'+k);if(sp)sp.textContent=v;lay();if(k=='chat'||k=='ms')ac();if(k=='res')location.reload()});
function rp(){var a=g('prof',[]);$('lxl').innerHTML=a.length?a.map(function(p,i){return '<div>'+esc(p.n)+' ('+esc(p.k)+') <button data-u="'+i+'">Usar</button><button data-d="'+i+'">✕</button></div>'}).join(''):'Sin perfiles guardados'}
$('lxcur').onclick=function(){$('lxau').value=L.getItem('player_auth_key')||'';$('lxnk').value=L.getItem('player_name')||''};
$('lxsv').onclick=function(){var n=$('lxpn').value.trim()||$('lxnk').value||'Perfil';var a=g('prof',[]);a.push({n:n,k:$('lxnk').value,a:$('lxau').value});sv('prof',a);rp()};
$('lxl').addEventListener('click',function(e){var a=g('prof',[]),u=e.target.dataset.u,d=e.target.dataset.d;
if(u!=null){L.setItem('player_auth_key',a[u].a);L.setItem('player_name',a[u].k);location.reload()}
if(d!=null){a.splice(d,1);sv('prof',a);rp()}});
$('lxuc').onclick=function(){U.style.display='none'};
$('lxug').onclick=function(){var v=$('lxui').value,m=v.match(/[?&]c=([^&#\s]+)/),id=m?m[1]:v.trim();if(!id)return;U.style.display='none';(window.top||window).location.replace('https://www.haxball.com/play?c='+id)};
var dr=null,dt=null;
function mev(type,x,y,el){el.dispatchEvent(new MouseEvent(type,{bubbles:true,cancelable:true,clientX:x,clientY:y,screenX:x,screenY:y,button:0,buttons:type=='mouseup'||type=='click'?0:1,view:window}))}
function dev(type,x,y,el){try{el.dispatchEvent(new DragEvent(type,{bubbles:true,cancelable:true,clientX:x,clientY:y,dataTransfer:dt,view:window}))}catch(e){}}
function elAt(x,y,f){return document.elementFromPoint(x,y)||f}
document.addEventListener('touchstart',function(e){var it=e.target.closest&&e.target.closest('.drag,.player-list-item,[draggable="true"]');if(!it)return;var h=it.classList.contains('drag');if(!h&&!Q('.room-view'))return;var t=e.changedTouches[0];e.preventDefault();dr={id:t.identifier,x:t.clientX,y:t.clientY,mv:false,el:it,h:h,ds:false,last:null};mev('mousedown',t.clientX,t.clientY,it)},O);
document.addEventListener('touchmove',function(e){if(!dr)return;for(var i=0;i<e.changedTouches.length;i++){var t=e.changedTouches[i];if(t.identifier!=dr.id)continue;e.preventDefault();var x=t.clientX,y=t.clientY;if(Math.abs(x-dr.x)+Math.abs(y-dr.y)>8)dr.mv=true;var el=elAt(x,y,dr.el);mev('mousemove',x,y,el);
if(!dr.h&&dr.mv){if(!dr.ds){dr.ds=true;try{dt=new DataTransfer()}catch(e2){dt=null}dev('dragstart',x,y,dr.el)}if(el!==dr.last){if(dr.last)dev('dragleave',x,y,dr.last);dev('dragenter',x,y,el);dr.last=el}dev('dragover',x,y,el)}}},O);
function dend(e){if(!dr)return;for(var i=0;i<e.changedTouches.length;i++){var t=e.changedTouches[i];if(t.identifier!=dr.id)continue;e.preventDefault();var x=t.clientX,y=t.clientY,el=elAt(x,y,dr.el);mev('mouseup',x,y,el);if(dr.ds){dev('drop',x,y,el);dev('dragend',x,y,dr.el)}else if(!dr.mv)mev('click',x,y,el);dr=null}}
document.addEventListener('touchend',dend,O);document.addEventListener('touchcancel',dend,O);
function mk(h,html,fn){var b=document.createElement('button');b.setAttribute('data-hook',h);b.innerHTML=html;b.addEventListener('click',fn);return b}
function filt(){var i=H('lx-si');if(!i)return;var q=i.value.toLowerCase();document.querySelectorAll('.roomlist-view tr').forEach(function(t){var n=t.querySelector('span[data-hook="name"]');if(n)t.style.display=n.textContent.toLowerCase().indexOf(q)<0?'none':''})}
function pf(){var d=parent.document;if(d.getElementById('lxps'))return;var s=d.createElement('style');s.id='lxps';s.textContent='.header,.rightbar{display:none!important}body{touch-action:none;user-select:none}';d.head.appendChild(s);var m=d.querySelector('meta[name=viewport]');if(m)m.setAttribute('content','width=device-width,initial-scale=1,maximum-scale=1,minimum-scale=1,user-scalable=0')}
function tick(){
if(!r.isConnected&&document.body)document.body.appendChild(r);if(!sc.isConnected&&document.head)document.head.appendChild(sc);if(!st.isConnected&&document.head)document.head.appendChild(st);
try{pf()}catch(e){}
var rl=Q('.roomlist-view');
if(rl){var j=H('join');if(j&&!H('lx-url'))after(j,mk('lx-url','<i class="icon-link"></i><div>URL Room</div>',function(){U.style.display='block';$('lxui').value='';$('lxui').focus()}));
if(!H('lx-search')){var p=rl.querySelector('.dialog > p:nth-child(2)');if(p){var d=document.createElement('div');d.className='label-input';d.setAttribute('data-hook','lx-search');d.style.backgroundColor='transparent';d.innerHTML='<label>Search a room:</label><input data-hook="lx-si" type="text">';after(p,d);d.querySelector('input').addEventListener('input',filt)}}
if(!H('lx-menu')){var s=H('settings'),b=mk('lx-menu','<i class="icon-cog"></i><div>LexApp</div>',openP);if(s)after(s,b);else{var bb=rl.querySelector('.buttons');if(bb)bb.appendChild(b)}}
filt()}
if(Q('.settings-view')){var ib=H('inputbtn');if(ib&&!H('lx-menu2')){var n=ib.cloneNode(true);n.setAttribute('data-hook','lx-menu2');n.innerHTML='<i class="icon-cog"></i><div>LexApp</div>';n.addEventListener('click',openP);after(ib,n)}}
var pl=!!Q('.game-view')&&!Q('.room-view')&&!Q('.settings-view')&&!Q('.roomlist-view')&&!Q('.choose-nickname-view')&&!Q('.disconnected-view');
if(Date.now()-ld>2500){ld=Date.now();var rv=Q('.room-view'),gv=Q('.game-view');if(rv)dR=dump(rv,0).slice(0,6000);if(gv&&!rv)dG=dump(gv,0).slice(0,3000)}
var de=document.documentElement;de.classList.toggle('lx-play',pl);de.classList.toggle('lx-lobby',!!Q('.room-view'));
var show=pl&&!prev;
K.style.display=(show||prev)?'block':'none';Z.style.display=show?'block':'none';
B.style.display=(prev||(show&&(c.mode=='fixed'||tid!=null)))?'block':'none';
if(!show&&tid!=null)end()}
setInterval(tick,400);tick();
}
document.readyState=='loading'?document.addEventListener('DOMContentLoaded',init):init();
})();
EOF
