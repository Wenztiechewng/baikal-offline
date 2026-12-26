package com.baikal.offline;
import android.app.*;import android.os.*;import android.content.*;import android.view.*;import android.widget.*;import android.graphics.drawable.*;
abstract class TravelUi extends Activity {
 static final int INK=0xff183b47,TEAL=0xff007478,PAPER=0xfff0f3ef,MUTE=0xff59747b,WHITE=0xffffffff,LIGHT=0xffe1eeeb;
 int lang;LinearLayout root,body;ScrollView scroll;
 String t(String a,String b,String c){return a;}int dp(float x){return 0;} void layout(String a,String b){}GradientDrawable bg(int c,int r){return null;}LinearLayout row(){return null;}LinearLayout col(){return null;}TextView text(String s,float n,int c){return null;}TextView bold(String s,float n,int c){return null;}TextView button(String s,int bg,int fg,Runnable a){return null;}void add(LinearLayout l,View v,int w,int h,float weight,int margin){}void block(LinearLayout l,View v,int margin){}LinearLayout card(LinearLayout c){return null;}void copy(String s){}void full(String a,String b){}void toast(String s){}
}
