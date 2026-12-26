package com.baikal.offline;
final class RouteProgress{
 final double distance,remaining,bearing;
 RouteProgress(double a,double b,double c){distance=a;remaining=b;bearing=c;}
 static RouteProgress find(float[] path,float x,float y){
  if(path==null||path.length<4)return null;double total=0,best=Double.POSITIVE_INFINITY,bestAt=0,bear=0,passed=0;
  for(int i=0;i+3<path.length;i+=2){
   double ax=path[i],ay=path[i+1],dx=path[i+2]-ax,dy=path[i+3]-ay,len=Math.hypot(dx,dy);
   if(len<.1)continue;double t=Math.max(0,Math.min(1,((x-ax)*dx+(y-ay)*dy)/(len*len))),px=ax+t*dx,py=ay+t*dy,distance=Math.hypot(x-px,y-py);
   if(distance<best){best=distance;bestAt=passed+t*len;bear=(Math.toDegrees(Math.atan2(dx,dy))+360)%360;}
   passed+=len;
  }total=passed;return Double.isFinite(best)?new RouteProgress(best,Math.max(0,total-bestAt),bear):null;
 }
}
