package com.baikal.offline;

import android.Manifest;
import android.app.*;
import android.content.*;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.media.*;
import android.os.*;
import android.speech.tts.*;
import android.view.*;
import android.webkit.*;
import android.widget.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.zip.*;
import org.json.*;
import org.vosk.Model;
import org.vosk.Recognizer;

/** Two-way, turn-taking speech interface, all recognition and translation on device. */
public final class ConversationActivity extends TravelUi {
 static final String ORIGIN="https://baikal.local.invalid/";
 final ExecutorService speech=Executors.newSingleThreadExecutor();
 final Handler handler=new Handler(Looper.getMainLooper());
 static final int CHINESE=0,RUSSIAN=1;
 volatile boolean dead=false,recording=false,stop=false,paused=false;
 boolean translating=false,ready=false,ttsReady=false,autoSpeak=true;
 int direction=CHINESE,generation=0,pendingPermission=CHINESE;
 String pendingText="";
 TextView zhMic,ruMic,status,partial,clear,voiceLabel;
 LinearLayout messages;
 ScrollView transcript;
 WebView web;
 TextToSpeech tts;
 static final int MAX_TURNS=30;
 int turns=0;
 @Override public void onCreate(Bundle state){
  super.onCreate(state);lang=getIntent().getIntExtra("lang",0);
  layout(t("面对面对话","FACE TO FACE","ДИАЛОГ"),t("双向麦克风 · 自动翻译 · 全程离线","Two microphones · automatic translation · offline","Два микрофона · автоперевод · офлайн"));
  LinearLayout head=card(body);head.addView(bold(t("轮流讲话，无需手动切换语言","Take turns speaking","Говорите по очереди"),18,INK));
  status=text(t("正在启动本地引擎…","Starting local engine…","Запуск локального движка…"),13,MUTE);block(head,status,5);
  partial=text("",16,TEAL);partial.setTextIsSelectable(true);block(head,partial,4);
  LinearLayout pair=row();zhMic=button("🎙\n"+t("我说中文","Speak Chinese","Китайский"),TEAL,WHITE,()->mic(CHINESE));zhMic.setTextSize(19);add(pair,zhMic,0,91,1,7);
  ruMic=button("🎙\nГоворите по-русски",INK,WHITE,()->mic(RUSSIAN));ruMic.setTextSize(16);add(pair,ruMic,0,91,1,0);block(head,pair,9);
  LinearLayout typed=row();add(typed,button(t("中文打字","Type Chinese","Ввести китайский"),LIGHT,TEAL,()->type(CHINESE)),0,42,1,7);add(typed,button(t("俄语打字","Type Russian","Ввести русский"),LIGHT,TEAL,()->type(RUSSIAN)),0,42,1,0);block(head,typed,7);
  LinearLayout options=row();Switch speak=new Switch(this);speak.setChecked(autoSpeak);speak.setOnCheckedChangeListener((v,c)->autoSpeak=c);voiceLabel=text(t("自动离线朗读","Auto offline speech","Автоозвучка офлайн"),13,INK);add(options,voiceLabel,0,42,1,3);add(options,speak,-2,42,0,9);clear=button(t("清空","Clear","Очистить"),LIGHT,TEAL,()->{if(!recording&&!translating)new AlertDialog.Builder(this).setMessage(t("清空本次对话？","Clear this conversation?","Очистить диалог?")).setNegativeButton(t("取消","Cancel","Отмена"),null).setPositiveButton(t("清空","Clear","Очистить"),(d,w)->{messages.removeAllViews();turns=0;}).show();});add(options,clear,-2,36,0,0);block(head,options,5);
  LinearLayout log=card(body);log.addView(bold(t("本次对话","Conversation","Диалог"),17,INK));transcript=new ScrollView(this);transcript.setFillViewport(false);transcript.setOnTouchListener((v,e)->{v.getParent().requestDisallowInterceptTouchEvent(e.getActionMasked()!=MotionEvent.ACTION_UP&&e.getActionMasked()!=MotionEvent.ACTION_CANCEL);return false;});messages=col();transcript.addView(messages);log.addView(transcript,new LinearLayout.LayoutParams(-1,dp(340)));block(body,text(t("点麦克风开始，讲话结束后点停止。对话仅保留在当前页面。语音包不齐时仍可以看译文，朗读不会联网。","Tap a microphone, speak, then stop. Conversation stays on this screen. Missing offline voices do not block text translation.","Нажмите микрофон, говорите, затем Стоп. Диалог только на экране. Без локального голоса перевод остаётся текстовым."),12,MUTE),9);
  initWeb();try{tts=new TextToSpeech(this,s->{ttsReady=s==TextToSpeech.SUCCESS;});}catch(Exception ignored){}
 }
 String heading(int d){return d==CHINESE?t("中文 → 俄语","Chinese → Russian","Китайский → русский"):t("俄语 → 中文","Russian → Chinese","Русский → китайский");}
 void updateButtons(){zhMic.setText(recording&&direction==CHINESE?t("■  停止","■  Stop","■  Стоп"):"🎙\n"+t("我说中文","Speak Chinese","Китайский"));ruMic.setText(recording&&direction==RUSSIAN?"■  Стоп":"🎙\nГоворите по-русски");zhMic.setEnabled(!translating&&(!recording||direction==CHINESE));ruMic.setEnabled(!translating&&(!recording||direction==RUSSIAN));zhMic.setAlpha(zhMic.isEnabled()?1f:.5f);ruMic.setAlpha(ruMic.isEnabled()?1f:.5f);}
 void mic(int d){if(translating)return;if(recording){if(d==direction){stop=true;status.setText(t("正在结束录音…","Finishing recording…","Завершение записи…"));}return;}if(!ready){toast(t("本地引擎正在启动","Local engine loading","Движок загружается"));return;}if(checkSelfPermission(Manifest.permission.RECORD_AUDIO)!=PackageManager.PERMISSION_GRANTED){pendingPermission=d;requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO},77);return;}record(d);}
 @Override public void onRequestPermissionsResult(int code,String[] p,int[] g){super.onRequestPermissionsResult(code,p,g);if(code==77&&g.length>0&&g[0]==PackageManager.PERMISSION_GRANTED)record(pendingPermission);}
 void type(int d){if(recording||translating)return;EditText e=new EditText(this);e.setTextSize(18);e.setMinLines(2);e.setFilters(new android.text.InputFilter[]{new android.text.InputFilter.LengthFilter(500)});new AlertDialog.Builder(this).setTitle(heading(d)).setView(e).setNegativeButton(t("取消","Cancel","Отмена"),null).setPositiveButton(t("翻译","Translate","Перевести"),(x,w)->translate(e.getText().toString(),d)).show();}
 File modelFolder(int d)throws IOException{
  String language=d==CHINESE?"zh":"ru",rootName=d==CHINESE?"vosk-model-small-cn-0.22":"vosk-model-small-ru-0.22";
  File parent=new File(getFilesDir(),"speech-v1/"+language),model=new File(parent,rootName),done=new File(parent,".complete");if(done.isFile()&&new File(model,"am/final.mdl").isFile())return model;
  parent.mkdirs();try(ZipInputStream zip=new ZipInputStream(new BufferedInputStream(getAssets().open("speech/"+language+".zip")))){String prefix=parent.getCanonicalPath()+File.separator;byte[] bytes=new byte[65536];for(ZipEntry z;(z=zip.getNextEntry())!=null;){File path=new File(parent,z.getName());if(!path.getCanonicalPath().startsWith(prefix))throw new IOException("Invalid archive");if(z.isDirectory()){path.mkdirs();continue;}File par=path.getParentFile();if(par!=null)par.mkdirs();try(OutputStream out=new BufferedOutputStream(new FileOutputStream(path))){for(int n;(n=zip.read(bytes))!=-1;)out.write(bytes,0,n);}}}
  if(!new File(model,"am/final.mdl").isFile())throw new IOException("Missing model");done.createNewFile();return model;
 }
 // Last-used speech model remains in memory while this screen is active. Different language replaces it.
 Model currentModel;int currentDir=-1;
 void record(int d){
  if(recording||translating)return;if(tts!=null)tts.stop();direction=d;recording=true;stop=false;partial.setText("");status.setText(t("准备离线语音模型…","Preparing offline speech model…","Подготовка локальной модели…"));updateButtons();
  speech.execute(()->{AudioRecord rec=null;Recognizer asr=null;StringBuilder words=new StringBuilder();String error="";
   try{
    if(currentModel==null||currentDir!=d){if(currentModel!=null){currentModel.close();currentModel=null;}File folder=modelFolder(d);if(stop||dead)throw new IOException("Cancelled");currentModel=new Model(folder.getAbsolutePath());currentDir=d;}
    if(stop||dead)throw new IOException("Cancelled");asr=new Recognizer(currentModel,16000f);
    int min=AudioRecord.getMinBufferSize(16000,AudioFormat.CHANNEL_IN_MONO,AudioFormat.ENCODING_PCM_16BIT);if(min<1)throw new IOException("Microphone");
    rec=new AudioRecord(MediaRecorder.AudioSource.VOICE_RECOGNITION,16000,AudioFormat.CHANNEL_IN_MONO,AudioFormat.ENCODING_PCM_16BIT,Math.max(min,8192));if(rec.getState()!=AudioRecord.STATE_INITIALIZED)throw new IOException("Microphone");
    rec.startRecording();if(rec.getRecordingState()!=AudioRecord.RECORDSTATE_RECORDING)throw new IOException("Microphone");
    runOnUiThread(()->{if(!dead)status.setText(d==CHINESE?t("正在听中文 · 说完按停止","Listening to Chinese · tap Stop","Слушаю китайский"):"Слушаю русский · нажмите Стоп");});
    short[] buf=new short[2048];long begin=SystemClock.elapsedRealtime(),last=0;
    while(!stop&&!dead&&SystemClock.elapsedRealtime()-begin<60000){
     int n=rec.read(buf,0,buf.length);if(n<0)throw new IOException("Mic read");if(n==0)continue;
     if(asr.acceptWaveForm(buf,n)){append(words,new JSONObject(asr.getResult()).optString("text"),d);}
     else if(SystemClock.elapsedRealtime()-last>450){last=SystemClock.elapsedRealtime();String v=words.toString()+new JSONObject(asr.getPartialResult()).optString("partial");if(d==CHINESE)v=v.replace(" ","");String preview=v;runOnUiThread(()->{if(!dead&&recording)partial.setText(preview);});}
    }append(words,new JSONObject(asr.getFinalResult()).optString("text"),d);
   }catch(Throwable e){error=e.getClass().getSimpleName();android.util.Log.e("BaikalConversation","Speech",e);}finally{if(rec!=null){try{rec.stop();}catch(Exception ignored){}rec.release();}if(asr!=null)try{asr.close();}catch(Exception ignored){}}
   String out=words.toString().trim(),issue=error;runOnUiThread(()->{if(dead)return;recording=false;updateButtons();if(out.isEmpty()){partial.setText("");status.setText(issue.isEmpty()?t("没有识别到语音","Speech not recognized","Речь не распознана"):t("语音输入未完成，请重试","Voice input interrupted; try again","Распознавание прервано"));return;}partial.setText(out);if(paused){status.setText(t("录音结束，返回后可重新翻译","Recording stopped","Запись остановлена"));return;}translate(out,d);});
  });
 }
 static void append(StringBuilder b,String s,int d){if(s==null||s.trim().isEmpty())return;if(d==CHINESE)b.append(s.replace(" ",""));else{if(b.length()>0)b.append(' ');b.append(s).append(' ');}}
 void translate(String value,int d){if(recording||translating||!ready||web==null)return;String s=value.trim();if(s.isEmpty())return;pendingText=s.length()>1000?s.substring(0,1000):s;direction=d;translating=true;partial.setText(pendingText);int id=++generation;status.setText(t("本地翻译中…","Translating on device…","Локальный перевод…"));updateButtons();
  web.evaluateJavascript("window.translateOffline("+JSONObject.quote(pendingText)+","+(d==CHINESE?"'zh','ru'":"'ru','zh'")+","+id+")",null);
  handler.postDelayed(()->{if(!dead&&translating&&generation==id){generation++;translating=false;updateButtons();status.setText(t("翻译超时，请使用短句","Timed out; try a shorter sentence","Время истекло; сократите фразу"));if(web!=null)web.evaluateJavascript("window.cancelOffline()",null);}},90000);
 }
 void bubble(String source,String target,int d){LinearLayout c=col();c.setPadding(dp(10),dp(9),dp(10),dp(9));c.setBackground(bg(d==CHINESE?0xffe0eeeb:0xffedf1f5,12));TextView h=bold(heading(d),12,TEAL);c.addView(h);TextView orig=text(source,15,MUTE);orig.setTextIsSelectable(true);block(c,orig,4);TextView tr=bold(target,21,INK);tr.setTextIsSelectable(true);block(c,tr,5);
  LinearLayout r=row();add(r,button("▶ "+t("朗读","Speak","Озвучить"),WHITE,TEAL,()->say(target,d)),0,35,1,4);add(r,button(t("大字","Large","Крупно"),WHITE,TEAL,()->full(target,heading(d))),0,35,1,4);add(r,button(t("复制","Copy","Копировать"),WHITE,TEAL,()->copy(target)),0,35,1,0);block(c,r,7);block(messages,c,6);turns++;if(turns>MAX_TURNS){messages.removeViewAt(0);turns--;}transcript.post(()->transcript.fullScroll(View.FOCUS_DOWN));}
 void say(String text,int d){if(text.isEmpty()||recording)return;if(!ttsReady||tts==null){toast(t("未安装离线朗读引擎","Offline voice not available","Локальный голос недоступен"));return;}Locale want=d==CHINESE?new Locale("ru","RU"):Locale.SIMPLIFIED_CHINESE;Voice voice=null;try{Set<Voice> vs=tts.getVoices();if(vs!=null)for(Voice v:vs){if(!v.isNetworkConnectionRequired()&&v.getLocale().getLanguage().equals(want.getLanguage())&&(v.getFeatures()==null||!v.getFeatures().contains("notInstalled"))){voice=v;if(v.getLocale().getCountry().equals(want.getCountry()))break;}}}catch(Exception ignored){}
  if(voice==null){status.setText(t("翻译成功；请先在系统安装对应离线朗读语音","Translated; install a matching offline system voice","Перевод готов; установите локальный голос"));return;}tts.setVoice(voice);tts.setSpeechRate(.91f);tts.speak(text,TextToSpeech.QUEUE_FLUSH,null,"dialogue-"+SystemClock.elapsedRealtime());
 }
 void initWeb(){web=new WebView(this);web.getSettings().setJavaScriptEnabled(true);web.getSettings().setAllowFileAccess(false);web.getSettings().setAllowContentAccess(false);web.getSettings().setDomStorageEnabled(false);
  web.addJavascriptInterface(new Object(){
   @JavascriptInterface public void engineReady(){runOnUiThread(()->{if(!dead){ready=true;status.setText(t("离线对话已就绪","Offline conversation ready","Офлайн-диалог готов"));}});}
   @JavascriptInterface public void translationResult(int id,String result){runOnUiThread(()->{if(dead||id!=generation)return;translating=false;updateButtons();String val=result==null?"":result.trim();if(val.isEmpty()){status.setText(t("未获得译文，请重试","Empty translation; retry","Пустой перевод"));return;}bubble(pendingText,val,direction);partial.setText("");status.setText(t("翻译完成 · 可以让对方讲话","Translated · other person can speak","Перевод готов · очередь собеседника"));if(autoSpeak&&!paused)say(val,direction);});}
   @JavascriptInterface public void translationError(int id,String err){runOnUiThread(()->{if(dead||(id!=generation&&id!=0))return;translating=false;updateButtons();status.setText(t("本地翻译失败，请重试短句","Local translation failed; try a short phrase","Ошибка перевода"));});}
  },"BaikalNative");
  web.setWebViewClient(new WebViewClient(){
   @Override public boolean shouldOverrideUrlLoading(WebView v,WebResourceRequest r){return !r.getUrl().toString().startsWith(ORIGIN);}
   @Override public WebResourceResponse shouldInterceptRequest(WebView v,WebResourceRequest r){String url=r.getUrl().toString(),p=r.getUrl().getPath();if(!url.startsWith(ORIGIN)||p==null||p.contains("..")||!r.getMethod().equals("GET"))return blocked();if(p.startsWith("/"))p=p.substring(1);if(!p.startsWith("translate/"))return blocked();String mime=p.endsWith(".js")?"application/javascript":p.endsWith(".html")?"text/html":p.endsWith(".json")?"application/json":p.endsWith(".wasm")?"application/wasm":"application/octet-stream";try{return new WebResourceResponse(mime,(p.endsWith(".js")||p.endsWith(".html")||p.endsWith(".json"))?"UTF-8":null,getAssets().open(p));}catch(IOException e){return blocked();}}
   @Override public boolean onRenderProcessGone(WebView v,RenderProcessGoneDetail d){ready=false;translating=false;root.removeView(v);v.destroy();web=null;updateButtons();status.setText(t("本地引擎停止，请重新打开对话","Engine stopped; reopen conversation","Движок остановлен; откройте диалог"));return true;}
  });root.addView(web,new LinearLayout.LayoutParams(1,1));web.loadUrl(ORIGIN+"translate/engine.html");
 }
 WebResourceResponse blocked(){return new WebResourceResponse("text/plain","UTF-8",403,"Blocked",Collections.emptyMap(),new ByteArrayInputStream(new byte[0]));}
 @Override protected void onPause(){paused=true;stop=true;if(tts!=null)tts.stop();super.onPause();}
 @Override protected void onResume(){super.onResume();paused=false;}
 @Override protected void onDestroy(){dead=true;stop=true;generation++;if(web!=null){web.removeJavascriptInterface("BaikalNative");root.removeView(web);web.destroy();web=null;}try{speech.execute(()->{if(currentModel!=null){currentModel.close();currentModel=null;}});}catch(Exception ignored){}speech.shutdown();if(tts!=null){tts.stop();tts.shutdown();}super.onDestroy();}
}
