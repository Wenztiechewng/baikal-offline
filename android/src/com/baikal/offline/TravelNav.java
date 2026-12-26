package com.baikal.offline;
import android.app.*;import android.content.*;import android.location.Location;import android.os.*;import android.view.*;import android.widget.*;import java.util.*;
/** Lodging selection, route start and map category selection helpers. */
final class TravelNav {
 static final String[] CATS={"food","stay","shop","health","sight","transport","fuel","money","toilet","police"};
 static final String[][] LABELS={{"餐饮","Food","Еда"},{"住宿","Lodging","Отели"},{"商店","Shops","Магазины"},{"医院/药店","Health","Аптеки"},{"景点","Sights","Места"},{"交通","Transport","Транспорт"},{"加油站","Fuel","АЗС"},{"银行/ATM","Bank / ATM","Банки"},{"卫生间","Toilets","Туалеты"},{"警察","Police","Полиция"}};
 static Set<String> filter(MainActivity a){Set<String> all=new HashSet<>(Arrays.asList(CATS));return new HashSet<>(a.pref.getStringSet("map_poi_filter",all));}
 static boolean visible(String cat,Set<String> chosen){return cat==null||cat.equals("place")||cat.equals("road")||cat.equals("pin")||chosen.contains(cat);}
 static String filterLabel(MainActivity a){Set<String> f=filter(a);return f.size()==CATS.length?a.t("兴趣点 · 全部","POIs · All","Объекты · Все"):a.t("兴趣点 · ","POIs · ","Объекты · ")+f.size()+"/"+CATS.length;}
 static void showFilter(MainActivity a){Set<String> initial=filter(a);boolean[] checked=new boolean[CATS.length];String[] labels=new String[CATS.length];for(int i=0;i<CATS.length;i++){checked[i]=initial.contains(CATS[i]);labels[i]=LABELS[i][a.lang];}
  new AlertDialog.Builder(a).setTitle(a.t("选择地图兴趣点 · 放大可见","Map POI filters · zoom in","Фильтры объектов · увеличьте карту"))
   .setMultiChoiceItems(labels,checked,(d,i,c)->checked[i]=c)
   .setNeutralButton(a.t("全部","All","Все"),(d,w)->{setFilter(a,new HashSet<>(Arrays.asList(CATS)));})
   .setNegativeButton(a.t("取消","Cancel","Отмена"),null)
   .setPositiveButton(a.t("应用","Apply","Применить"),(d,w)->{HashSet<String> chosen=new HashSet<>();for(int i=0;i<CATS.length;i++)if(checked[i])chosen.add(CATS[i]);setFilter(a,chosen);}).show();
 }
 static void setFilter(MainActivity a,Set<String> chosen){a.pref.edit().putStringSet("map_poi_filter",chosen).apply();Enhance.applyPoiFilter(a.map,false);Enhance.refresh(a);if(a.map!=null)a.map.invalidate();}
 static void home(MainActivity a){ArrayList<PlanStore.Entry> all=PlanStore.lodgings(a);if(all.isEmpty()){new AlertDialog.Builder(a).setTitle(a.t("没有已标记住宿","No lodging pins","Нет меток отелей")).setMessage(a.t("请在行程中添加住宿类别、日期和地图坐标。","Add a lodging entry with dates and map coordinates in Trip.","Добавьте отель с датами и координатами.")).setPositiveButton(a.t("去行程","Trip","Поездка"),(d,w)->Enhance.go(a,1,a.lang)).setNegativeButton(a.t("取消","Cancel","Отмена"),null).show();return;}String day=PlanStore.localDate();PlanStore.Entry pick=PlanStore.chooseLodging(all,day);showHotel(a,pick,all);}
 static void showHotel(MainActivity a,PlanStore.Entry e,ArrayList<PlanStore.Entry> all){if(e==null)return;String day=PlanStore.localDate();boolean current=PlanStore.currentLodging(e,day);String status=current?a.t("今日住宿","Tonight's lodging","Сегодняшний отель"):a.t("所选住宿（今天没有对应入住）","Selected lodging (no stay today)","Выбранный отель (нет проживания сегодня)");
  String distance=fresh(a.fix)?"\n"+a.t("直线距离 ","Straight-line distance ","По прямой ")+Enhance.km(distance(a.fix,e)):"\n"+a.t("尚未取得近期 GPS 定位","Recent GPS fix unavailable","Нет свежей GPS-позиции");
  String message=status+" · "+day+"\n"+e.date+" → "+e.end+"\n"+e.title+"\n"+e.address+distance;
  String[] opts={a.t("步行回住宿","Walk back","Пешком"),a.t("驾车回住宿","Drive back","На машине"),a.t("查看地图","View on map","На карте"),a.t("俄语地址卡","Taxi address","Адрес для такси"),a.t("选择其他住宿","Choose another lodging","Другой отель")};
  LinearLayout content=new LinearLayout(a);content.setOrientation(1);content.setPadding(Enhance.dp(a,15),Enhance.dp(a,5),Enhance.dp(a,15),Enhance.dp(a,5));TextView summary=new TextView(a);summary.setText(message);summary.setTextColor(Enhance.INK);summary.setTextSize(15);summary.setPadding(0,0,0,Enhance.dp(a,9));content.addView(summary);
  ScrollView sv=new ScrollView(a);sv.addView(content);AlertDialog dialog=new AlertDialog.Builder(a).setTitle(a.t("一键回住宿","Back to lodging","Вернуться в отель")).setView(sv).setNegativeButton(a.t("取消","Cancel","Отмена"),null).create();
  for(int w=0;w<opts.length;w++){final int k=w;TextView b=Enhance.b(a,opts[w],w<2?Enhance.TEAL:Enhance.LIGHT,w<2?Enhance.WHITE:Enhance.TEAL,()->{dialog.dismiss();if(k==0||k==1)routeHome(a,e,k==0?1:2);else if(k==2){cancelPending(a);a.showPoi(e.poi(),true);}else if(k==3)address(a,e);else chooseOther(a,all);});LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(-1,Enhance.dp(a,42));lp.topMargin=Enhance.dp(a,5);content.addView(b,lp);}dialog.show(); 
 }
 static void chooseOther(MainActivity a,ArrayList<PlanStore.Entry> all){String[] l=new String[all.size()];for(int i=0;i<l.length;i++){PlanStore.Entry e=all.get(i);l[i]=e.date+" · "+e.title;}new AlertDialog.Builder(a).setTitle(a.t("选择住宿","Choose lodging","Выбрать отель")).setItems(l,(d,i)->showHotel(a,all.get(i),all)).setNegativeButton(a.t("取消","Cancel","Отмена"),null).show();}
 static void address(MainActivity a,PlanStore.Entry e){String str="Пожалуйста, отвезите меня сюда:\n"+e.title+"\n"+e.address;TextView x=new TextView(a);x.setText(str);x.setTextSize(22);x.setTextColor(0xff183b47);x.setPadding(25,22,25,22);new AlertDialog.Builder(a).setTitle(a.t("请带我去这里","Please take me here","Отвезите меня сюда")).setView(x).setPositiveButton(a.t("复制","Copy","Копировать"),(d,w)->{((android.content.ClipboardManager)a.getSystemService(Context.CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("Address",str));}).setNegativeButton(a.t("关闭","Close","Закрыть"),null).show();}
 static boolean fresh(Location l){return l!=null&&l.hasAccuracy()&&l.getAccuracy()<=200&&Math.abs(System.currentTimeMillis()-l.getTime())<=120000;}
 static double distance(Location l,PlanStore.Entry e){float[] x=new float[1];Location.distanceBetween(l.getLatitude(),l.getLongitude(),e.lat,e.lon,x);return x[0];}
 static void cancelPending(MainActivity a){Enhance.State s=Enhance.st(a);s.pendingHome=-1;s.pendingUntil=0;}
 static void routeHome(MainActivity a,PlanStore.Entry e,int mode){a.showPoi(e.poi(),true);Enhance.State s=Enhance.st(a);s.pendingHome=e.id;s.pendingHomeMode=mode;s.pendingUntil=android.os.SystemClock.elapsedRealtime()+90000;Enhance.refresh(a);new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(()->{if(s.pendingHome==e.id&&android.os.SystemClock.elapsedRealtime()>=s.pendingUntil){cancelPending(a);Enhance.refresh(a);}},91000);
  if(fresh(a.fix)){finishPending(a);return;}a.locate();Toast.makeText(a,a.t("等待 GPS 定位后自动规划","Waiting for GPS before routing","Маршрут после GPS"),Toast.LENGTH_LONG).show();}
 static void finishPending(MainActivity a){Enhance.State s=Enhance.st(a);if(s.pendingHome<0)return;if(android.os.SystemClock.elapsedRealtime()>s.pendingUntil){cancelPending(a);return;}if(a.selected==null||a.selected.id!=-2000-s.pendingHome){cancelPending(a);return;}if(!fresh(a.fix))return;float x=MainActivity.mx(a.fix.getLongitude()),y=MainActivity.my(a.fix.getLatitude());int mode=s.pendingHomeMode;cancelPending(a);
  if(x<MainActivity.MINX||x>MainActivity.MAXX||y<MainActivity.MINY||y>MainActivity.MAXY){Toast.makeText(a,a.t("当前位置不在离线地图区域内","Outside offline map coverage","Вне покрытия карты"),Toast.LENGTH_LONG).show();return;}
  a.startX=x;a.startY=y;a.calculate(mode);s.follow=true;Enhance.refresh(a);
 }
}
