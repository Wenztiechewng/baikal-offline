package com.baikal.offline;
import android.app.*;import android.os.*;import android.content.*;import android.location.*;import android.graphics.*;import android.view.*;import android.widget.*;
public class MainActivity extends Activity implements LocationListener {
 int lang,version; boolean ready,locating,chooseStart; float startX,startY;Location fix; LocationManager lm; android.content.SharedPreferences pref;LinearLayout root,footer,header,places;TextView info;MapView map;Poi selected;float[] route;String notice;static final float MINX=-23800,MAXX=282200,MINY=-38920,MAXY=194600;
 String t(String a,String b,String c){return a;} int dp(float v){return 0;} static float mx(double d){return 0;}static float my(double d){return 0;}static double lon(float x){return 0;}static double lat(float y){return 0;}void locate(){}void calculate(int mode){}void showPoi(Poi p,boolean z){}void updateFooter(){}void statusText(){}void openTrip(){}String poiName(Poi p){return "";}String coord(float x,float y){return "";}
 static class Poi{long id;float x,y;String cat,ru,en,zh;int rank;Poi(long a,float b,float c,String d,String e,String f,String g,int h){}}
 static class Layer {java.util.ArrayList<Poi> p;}
 class MapView extends View {MapView(){super(MainActivity.this);}Layer layer;float cx,cy,mpp;float sx(float x){return 0;}float sy(float y){return 0;}float wx(float x){return 0;}float wy(float y){return 0;}void move(float a,float b,float c){}void fit(float[] xy){}void requestData(){} }
 protected void onActivityResult(int r,int c,Intent d){}
 public void onLocationChanged(Location l){}
}
