package com.baikal.offline;
public class RouteProgressTest{
 public static void main(String[] args){
  RouteProgress p=RouteProgress.find(new float[]{0,0,100,0,100,100},50,10);
  if(Math.abs(p.distance-10)>.01||Math.abs(p.remaining-150)>.01||Math.abs(p.bearing-90)>.01)throw new AssertionError();
  RouteProgress q=RouteProgress.find(new float[]{0,0,0,200},90,50);
  if(Math.abs(q.distance-90)>.01||Math.abs(q.remaining-150)>.01)throw new AssertionError();
  System.out.println("Route progress PASS (projection, remaining distance, off-route distance, bearing)");
 }
}
