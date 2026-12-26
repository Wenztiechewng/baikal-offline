package com.baikal.offline;
import android.content.*;import org.json.*;import java.util.*;
final class PlanStore {
 static final String KEY="editable-trip";
 static class Entry{
  long id;String date,end,title,details,address,kind;double lat,lon;
  Entry(long i,String d,String e,String t,String n,String ad,String k,double a,double b){id=i;date=d;end=e;title=t;details=n;address=ad;kind=k;lat=a;lon=b;}
  boolean hasMap(){return Double.isFinite(lat)&&Double.isFinite(lon)&&lon>=103.65&&lon<=108.15&&lat>=51.65&&lat<=53.75;}
  MainActivity.Poi poi(){return new MainActivity.Poi(-2000-id,MainActivity.mx(lon),MainActivity.my(lat),kind.equals("hotel")?"stay":kind.equals("flight")?"transport":"pin",title,title,title,12);}
  JSONObject json()throws JSONException{return new JSONObject().put("id",id).put("date",date).put("end",end).put("title",title).put("details",details).put("address",address).put("kind",kind).put("lat",Double.isFinite(lat)?lat:JSONObject.NULL).put("lon",Double.isFinite(lon)?lon:JSONObject.NULL);}
  static Entry from(JSONObject j){return new Entry(j.optLong("id"),j.optString("date"),j.optString("end"),j.optString("title"),j.optString("details"),j.optString("address"),j.optString("kind","place"),j.optDouble("lat",Double.NaN),j.optDouble("lon",Double.NaN));}
 }
 static android.content.SharedPreferences pref(Context c){return c.getSharedPreferences(KEY,Context.MODE_PRIVATE);}
 static ArrayList<Entry> defaults(){
  ArrayList<Entry> a=new ArrayList<>();
  a.add(new Entry(1,"2027-01-19","2027-01-19","CA869 · Beijing PEK → Irkutsk IKT","13:00 PEK T3 → 16:00 IKT (UTC+8) · Air China. Booking showed a schedule-change notice; verify before travel.","Иркутск, ул. Ширямова, 13","flight",52.272940647,104.355779412));
  a.add(new Entry(2,"2027-01-19","2027-01-20","Montana Hostel","1 night · Economy room","Иркутск, ул. Карла Либкнехта, 6","hotel",52.287859712,104.293485294));
  a.add(new Entry(3,"2027-01-20","2027-01-21","Legenda Bajkala Hotel · Легенда Байкала","1 night · Standard double, road view","Листвянка, ул. Исток Ангары, 11","hotel",51.873008,104.828568));
  a.add(new Entry(4,"2027-01-21","2027-01-24","Montana Hostel","3 nights · 6-bed dorm","Иркутск, ул. Карла Либкнехта, 6","hotel",52.287859712,104.293485294));
  a.add(new Entry(5,"2027-01-24","2027-01-24","CA610 · Irkutsk IKT → Beijing PEK","19:05 IKT → 22:00 PEK T3 (UTC+8) · Air China","Иркутск, ул. Ширямова, 13","flight",52.272940647,104.355779412));
  return a;
 }
 static ArrayList<Entry> get(Context c){String s=pref(c).getString("entries",null);ArrayList<Entry>a=new ArrayList<>();if(s==null){a=defaults();save(c,a);}else try{JSONArray j=new JSONArray(s);for(int i=0;i<j.length();i++){JSONObject o=j.optJSONObject(i);if(o!=null)a.add(Entry.from(o));}}catch(Exception e){}Collections.sort(a,Comparator.comparing((Entry e)->e.date).thenComparingLong(e->e.id));return a;}
 static boolean save(Context c,List<Entry>a){try{JSONArray j=new JSONArray();for(Entry e:a)j.put(e.json());return pref(c).edit().putString("entries",j.toString()).commit();}catch(Exception e){return false;}}
 static String localDate(){java.text.SimpleDateFormat f=new java.text.SimpleDateFormat("yyyy-MM-dd",Locale.US);f.setTimeZone(TimeZone.getTimeZone("Asia/Irkutsk"));return f.format(new java.util.Date());}
 static ArrayList<Entry> lodgings(Context c){ArrayList<Entry> out=new ArrayList<>();for(Entry e:get(c))if(e.kind.equals("hotel")&&e.hasMap())out.add(e);return out;}
 static Entry chooseLodging(List<Entry> entries,String day){
  Entry active=null,next=null,last=null;
  for(Entry e:entries){if(!e.kind.equals("hotel")||!e.hasMap()||e.date.isEmpty())continue;
   String end=e.end.isEmpty()?e.date:e.end;
   boolean during=e.date.compareTo(day)<=0&&end.compareTo(day)>0;
   if(during){if(active==null||e.date.compareTo(active.date)>0)active=e;}
   else if(e.date.compareTo(day)>=0){if(next==null||e.date.compareTo(next.date)<0)next=e;}
   else if(last==null||e.date.compareTo(last.date)>0)last=e;
  }return active!=null?active:next!=null?next:last;
 }
 static boolean currentLodging(Entry e,String day){return e!=null&&e.date.compareTo(day)<=0&&!e.end.isEmpty()&&e.end.compareTo(day)>0;}
 static Entry byId(Context c,long id){for(Entry e:get(c))if(e.id==id)return e;return null;}
 static void upsert(Context c,Entry e){ArrayList<Entry>a=get(c);boolean has=false;for(int i=0;i<a.size();i++)if(a.get(i).id==e.id){a.set(i,e);has=true;break;}if(!has)a.add(e);save(c,a);}
 static void remove(Context c,long id){ArrayList<Entry>a=get(c);a.removeIf(e->e.id==id);save(c,a);}
}
