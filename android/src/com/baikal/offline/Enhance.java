package com.baikal.offline;
import android.app.*;import android.content.*;import android.content.pm.PackageManager;import android.content.res.Configuration;import android.graphics.*;import android.graphics.drawable.GradientDrawable;import android.location.*;import android.os.*;import android.view.*;import android.widget.*;import java.util.*;

public final class Enhance {
 static final int INK=0xff183b47,TEAL=0xff007478,LIGHT=0xffe1eeeb,WHITE=0xffffffff,MUTE=0xff59747b;
 static final Map<MainActivity,State> states=new WeakHashMap<>();
 static class State{boolean follow=false,pausedGps=false;int mode=2;float touchX,touchY;TextView status,followButton,recalc,filterButton;long pendingHome=-1,pendingUntil=0;int pendingHomeMode=1;MainActivity.Layer rawLayer;ArrayList<MainActivity.Poi> rawPois=new ArrayList<>();LinearLayout navPanel;ArrayList<PlanStore.Entry> plan=new ArrayList<>();}
 static State st(MainActivity a){State s=states.get(a);if(s==null){s=new State();states.put(a,s);}return s;}
 static String t(int lang,String a,String b,String c){return lang==0?a:lang==1?b:c;}
 static int dp(Context c,float n){return Math.round(n*c.getResources().getDisplayMetrics().density);}
 static GradientDrawable bg(int color,int radius,Context c){GradientDrawable d=new GradientDrawable();d.setColor(color);d.setCornerRadius(dp(c,radius));return d;}
 static TextView b(Activity a,String text,int color,int fg,Runnable action){TextView x=new TextView(a);x.setText(text);x.setTextColor(fg);x.setTextSize(13);x.setTypeface(null,android.graphics.Typeface.BOLD);x.setGravity(Gravity.CENTER);x.setPadding(dp(a,5),dp(a,8),dp(a,5),dp(a,8));x.setBackground(bg(color,10,a));x.setOnClickListener(v->action.run());return x;}
 static LinearLayout row(Activity a){LinearLayout l=new LinearLayout(a);l.setOrientation(0);l.setGravity(Gravity.CENTER_VERTICAL);return l;}
 static void add(LinearLayout l,View v,float weight,int h,int margin){LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(0,dp(l.getContext(),h),weight);p.rightMargin=dp(l.getContext(),margin);l.addView(v,p);}
 static void start(Activity a,Class<?> clazz,int lang){Intent i=new Intent(a,clazz);i.putExtra("lang",lang);a.startActivity(i);}
 static void go(Activity a,int tab,int lang){if(a instanceof MainActivity){switch(tab){case 0:return;case 1:start(a,PlanActivity.class,lang);return;case 2:start(a,TranslateActivity.class,lang);return;case 3:start(a,ToolsActivity.class,lang);return;}}
  Intent i=new Intent(a,MainActivity.class);i.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP|Intent.FLAG_ACTIVITY_SINGLE_TOP);i.putExtra("new_tab",tab);a.startActivity(i);
 }
 public static void openMap(Activity a,int lang,long id){Intent i=new Intent(a,MainActivity.class);i.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP|Intent.FLAG_ACTIVITY_SINGLE_TOP);i.putExtra("plan_id",id);a.startActivity(i);}
 static void bottom(Activity a,LinearLayout root,int lang,int active){
  if(root.findViewWithTag("baikal_bottom")!=null)return;LinearLayout nav=row(a);nav.setTag("baikal_bottom");nav.setBackgroundColor(INK);nav.setPadding(dp(a,8),dp(a,7),dp(a,8),dp(a,7));
  String[] labels={t(lang,"地图","Map","Карта"),t(lang,"行程","Trip","Поездка"),t(lang,"翻译","Translate","Перевод"),t(lang,"工具","Tools","Сервис")};String[] icons={"⌖","✦","文","☷"};
  for(int i=0;i<4;i++){int tab=i;TextView x=b(a,icons[i]+"\n"+labels[i],active==i?TEAL:INK,WHITE,()->go(a,tab,lang));x.setTextSize(12);add(nav,x,1,54,i==3?0:4);}root.addView(nav,new LinearLayout.LayoutParams(-1,-2));
 }
 public static void attachMain(MainActivity a){
  State s=st(a);s.plan=PlanStore.get(a);
  if(a.root.findViewWithTag("baikal_navpanel")==null){
   LinearLayout c=new LinearLayout(a);c.setTag("baikal_navpanel");c.setOrientation(1);c.setPadding(dp(a,10),dp(a,5),dp(a,10),dp(a,5));c.setBackground(bg(WHITE,10,a));s.navPanel=c;
   LinearLayout r=row(a);s.followButton=b(a,t(a.lang,"实时跟随","Follow GPS","Следить за GPS"),LIGHT,TEAL,()->{s.follow=!s.follow;if(s.follow){a.locate();if(a.fix!=null)onFix(a);}refresh(a);});add(r,s.followButton,1,36,6);
   s.recalc=b(a,t(a.lang,"从当前位置重算","Recalculate","Пересчитать"),LIGHT,TEAL,()->recalc(a));add(r,s.recalc,1,36,0);c.addView(r);
   LinearLayout r2=row(a);add(r2,b(a,t(a.lang,"⌂ 回住宿","⌂ Back to lodging","⌂ В отель"),TEAL,WHITE,()->TravelNav.home(a)),1,36,6);
   s.filterButton=b(a,TravelNav.filterLabel(a),LIGHT,TEAL,()->TravelNav.showFilter(a));add(r2,s.filterButton,1,36,0);LinearLayout.LayoutParams r2p=new LinearLayout.LayoutParams(-1,-2);r2p.topMargin=dp(a,4);c.addView(r2,r2p);
   s.status=new TextView(a);s.status.setTextSize(12);s.status.setTextColor(INK);s.status.setPadding(dp(a,4),dp(a,4),0,0);c.addView(s.status);a.root.addView(c,Math.max(0,a.root.getChildCount()-1),new LinearLayout.LayoutParams(-1,-2));
  }bottom(a,a.root,a.lang,0);refresh(a);
  if(Build.VERSION.SDK_INT>=29&&a.map!=null)a.map.setForceDarkAllowed(false);
  handle(a,a.getIntent());
 }
 public static void attachTravel(TravelUi a){int active=a instanceof PlanActivity||a.getClass().getSimpleName().equals("TripActivity")?1:a instanceof ScanActivity||a instanceof ConversationActivity||a.getClass().getSimpleName().equals("TranslateActivity")?2:3;
  if(a.getClass().getSimpleName().equals("TranslateActivity")){LinearLayout shortcuts=row(a);add(shortcuts,b(a,t(a.lang,"🎙 双人对话","🎙 Face to face","🎙 Диалог"),TEAL,WHITE,()->start(a,ConversationActivity.class,a.lang)),1,48,6);add(shortcuts,b(a,t(a.lang,"▣ 拍照翻译","▣ Photo translation","▣ Фото"),LIGHT,TEAL,()->start(a,ScanActivity.class,a.lang)),1,48,0);a.body.addView(shortcuts,new LinearLayout.LayoutParams(-1,-2));}
  if(a.getClass().getSimpleName().equals("ToolsActivity")){TextView night=b(a,t(a.lang,"深色模式 · 切换","Toggle dark mode","Тёмная тема"),LIGHT,TEAL,()->night(a));a.root.addView(night,new LinearLayout.LayoutParams(-1,dp(a,38)));}
  bottom(a,a.root,a.lang,active);
 }
 static void night(Activity a){if(Build.VERSION.SDK_INT>=31){UiModeManager m=(UiModeManager)a.getSystemService(Context.UI_MODE_SERVICE);boolean dark=(a.getResources().getConfiguration().uiMode&Configuration.UI_MODE_NIGHT_MASK)==Configuration.UI_MODE_NIGHT_YES;m.setApplicationNightMode(dark?UiModeManager.MODE_NIGHT_NO:UiModeManager.MODE_NIGHT_YES);}else Toast.makeText(a,"Use system display theme / 请在系统设置切换深色主题",Toast.LENGTH_LONG).show();}
 public static void handle(MainActivity a,Intent i){if(i==null)return;State s=st(a);s.plan=PlanStore.get(a);if(i.hasExtra("plan_id")){long id=i.getLongExtra("plan_id",-1);i.removeExtra("plan_id");PlanStore.Entry e=PlanStore.byId(a,id);if(e!=null&&e.hasMap()){a.showPoi(e.poi(),true);onFooter(a);}}
  if(i.hasExtra("trip_pin")||i.hasExtra("trip_overview")){a.onActivityResult(31,Activity.RESULT_OK,i);i.removeExtra("trip_pin");i.removeExtra("trip_from");i.removeExtra("trip_overview");}if(i.hasExtra("new_tab")){int tab=i.getIntExtra("new_tab",0);i.removeExtra("new_tab");if(tab!=0)go(a,tab,a.lang);}if(a.map!=null)a.map.invalidate();}
 public static void onResume(MainActivity a){State s=st(a);s.plan=PlanStore.get(a);if(a.map!=null)a.map.invalidate();if(s.pausedGps&&a.lm!=null){try{if(a.checkSelfPermission(android.Manifest.permission.ACCESS_FINE_LOCATION)==PackageManager.PERMISSION_GRANTED)a.lm.requestLocationUpdates(LocationManager.GPS_PROVIDER,1000,2,a);}catch(Exception ignored){}}s.pausedGps=false;refresh(a);}
 public static void onPause(MainActivity a){State s=st(a);s.pausedGps=a.locating;try{a.lm.removeUpdates(a);}catch(Exception ignored){}}
 public static void setMode(MainActivity a,int mode){st(a).mode=mode;}
 static String km(double x){return x<1000?String.format(Locale.US,"%.0f m",x):String.format(Locale.US,"%.1f km",x/1000);}
 static String bearing(int lang,double deg){String[] d={"N","NE","E","SE","S","SW","W","NW"};String[] z={"北","东北","东","东南","南","西南","西","西北"};String[] r={"С","СВ","В","ЮВ","Ю","ЮЗ","З","СЗ"};int i=((int)Math.round(deg/45))%8;return lang==0?z[i]:lang==1?d[i]:r[i];}
 public static void refresh(MainActivity a){State s=st(a);if(s.status==null)return;if(s.filterButton!=null)s.filterButton.setText(TravelNav.filterLabel(a));s.followButton.setText(s.follow?t(a.lang,"停止跟随","Stop following","Остановить") :t(a.lang,"实时跟随","Follow GPS","Следить за GPS"));s.recalc.setEnabled(a.fix!=null&&a.selected!=null&&a.route!=null);s.recalc.setAlpha(s.recalc.isEnabled()?1f:.45f);
  s.status.setTextColor(INK);if(s.pendingHome>=0){s.status.setText(t(a.lang,"等待 GPS，随后规划返程","Waiting for GPS to route home","Ожидаю GPS для маршрута"));return;}if(a.fix==null){s.status.setText(a.route!=null?t(a.lang,"路线已规划 · 等待 GPS 后显示剩余距离","Route ready · GPS needed for live progress","Маршрут готов · нужен GPS"):t(a.lang,"北向地图 · GPS 跟随与路线进度","North-up · GPS follow and route progress","Север сверху · GPS и прогресс"));return;}
  RouteProgress p=RouteProgress.find(a.route,MainActivity.mx(a.fix.getLongitude()),MainActivity.my(a.fix.getLatitude()));if(p==null){s.status.setText(t(a.lang,"已定位 · 精度 ","GPS · Accuracy ","GPS · Точность ")+km(a.fix.getAccuracy()));return;}
  boolean off=a.fix.getAccuracy()<100&&p.distance>Math.max(60,a.fix.getAccuracy()*2.0);
  String message=t(a.lang,"剩余 ","Remaining ","Осталось ")+km(p.remaining)+"  ·  "+t(a.lang,"路线方向 ","Route direction ","Направление ")+bearing(a.lang,p.bearing);
  if(off)message+="  ·  "+t(a.lang,"偏离路线 ","Off route ","Вне маршрута ")+km(p.distance);s.status.setTextColor(off?0xffb54b30:INK);s.status.setText(message);
 }
 public static void onFix(MainActivity a){State s=st(a);TravelNav.finishPending(a);if(a.fix!=null&&s.follow&&a.map!=null){float x=MainActivity.mx(a.fix.getLongitude()),y=MainActivity.my(a.fix.getLatitude());if(x>=MainActivity.MINX&&x<=MainActivity.MAXX&&y>=MainActivity.MINY&&y<=MainActivity.MAXY)a.map.move(x,y,Math.min(a.map.mpp,7));}refresh(a);}
 public static void touch(MainActivity.MapView v,MotionEvent e){MainActivity a=(MainActivity)v.getContext();State s=st(a);if(e.getActionMasked()==MotionEvent.ACTION_DOWN){s.touchX=e.getX();s.touchY=e.getY();}else if(e.getActionMasked()==MotionEvent.ACTION_MOVE&&s.follow&&(e.getPointerCount()>1||Math.hypot(e.getX()-s.touchX,e.getY()-s.touchY)>dp(a,10))){s.follow=false;refresh(a);}}
 static void recalc(MainActivity a){if(a.fix==null||a.selected==null)return;a.startX=MainActivity.mx(a.fix.getLongitude());a.startY=MainActivity.my(a.fix.getLatitude());a.calculate(st(a).mode);refresh(a);}
 public static void onFooter(MainActivity a){State s=st(a);if(s.pendingHome>=0&&(a.selected==null||a.selected.id!=-2000-s.pendingHome))TravelNav.cancelPending(a);refresh(a);if(a.selected==null||a.chooseStart||a.footer==null)return;MainActivity.Poi p=a.selected;
  PlanStore.Entry own=p.id<=-2000?PlanStore.byId(a,-2000-p.id):null;if(own!=null&&!own.address.isEmpty()){TextView addr=new TextView(a);addr.setText(own.address);addr.setTextSize(12);addr.setTextColor(INK);a.footer.addView(addr);}
  TextView add=b(a,t(a.lang,"＋ 加入可编辑行程","＋ Add to itinerary","＋ Добавить в план"),LIGHT,TEAL,()->{Intent i=new Intent(a,PlanActivity.class);i.putExtra("lang",a.lang);i.putExtra("new_lat",MainActivity.lat(p.y));i.putExtra("new_lon",MainActivity.lon(p.x));i.putExtra("new_note",a.poiName(p));a.startActivity(i);});a.footer.addView(add,new LinearLayout.LayoutParams(-1,dp(a,34)));
 }
 public static void applyPoiFilter(MainActivity.MapView v,boolean fromLoad){if(v==null||v.layer==null)return;MainActivity a=(MainActivity)v.getContext();State s=st(a);if(fromLoad||s.rawLayer!=v.layer){s.rawLayer=v.layer;s.rawPois=new ArrayList<>(v.layer.p);}Set<String> cats=TravelNav.filter(a);v.layer.p.clear();for(MainActivity.Poi p:s.rawPois)if(TravelNav.visible(p.cat,cats))v.layer.p.add(p);v.invalidate();}
 public static void draw(MainActivity.MapView v,Canvas c){MainActivity a=(MainActivity)v.getContext();State s=st(a);Paint p=new Paint(Paint.ANTI_ALIAS_FLAG);HashSet<String> coords=new HashSet<>();for(PlanStore.Entry e:s.plan){if(!e.hasMap()||!newMarker(e))continue;String k=String.format(Locale.US,"%.4f:%.4f",e.lat,e.lon);if(!coords.add(k))continue;float x=v.sx(MainActivity.mx(e.lon)),y=v.sy(MainActivity.my(e.lat));if(x<0||x>v.getWidth()||y<0||y>v.getHeight())continue;p.setStyle(Paint.Style.FILL);p.setColor(WHITE);c.drawCircle(x,y,dp(a,11),p);p.setColor(0xffa36b39);c.drawCircle(x,y,dp(a,8),p);p.setColor(WHITE);p.setTextAlign(Paint.Align.CENTER);p.setTextSize(dp(a,11));c.drawText("★",x,y+dp(a,4),p);}
  if(a.fix!=null&&a.fix.hasBearing()&&a.fix.hasSpeed()&&a.fix.getSpeed()>.8){float x=v.sx(MainActivity.mx(a.fix.getLongitude())),y=v.sy(MainActivity.my(a.fix.getLatitude()));c.save();c.translate(x,y);c.rotate(a.fix.getBearing());Path q=new Path();q.moveTo(0,-dp(a,14));q.lineTo(-dp(a,8),dp(a,8));q.lineTo(0,dp(a,4));q.lineTo(dp(a,8),dp(a,8));q.close();p.setColor(WHITE);p.setStyle(Paint.Style.STROKE);p.setStrokeWidth(dp(a,3));c.drawPath(q,p);p.setColor(0xff287ce1);p.setStyle(Paint.Style.FILL);c.drawPath(q,p);c.restore();}
 }
 static boolean newMarker(PlanStore.Entry e){if(e.id>5)return true;for(PlanStore.Entry original:PlanStore.defaults())if(original.id==e.id)return Math.abs(original.lat-e.lat)>0.00025||Math.abs(original.lon-e.lon)>0.00025;return true;}
 public static boolean select(MainActivity.MapView v,float x,float y){MainActivity a=(MainActivity)v.getContext();if(a.chooseStart)return false;State s=st(a);PlanStore.Entry best=null;double d=dp(a,25);for(PlanStore.Entry e:s.plan){if(!e.hasMap()||!newMarker(e))continue;double dist=Math.hypot(v.sx(MainActivity.mx(e.lon))-x,v.sy(MainActivity.my(e.lat))-y);if(dist<d){d=dist;best=e;}}if(best==null)return false;a.showPoi(best.poi(),false);return true;}
}
