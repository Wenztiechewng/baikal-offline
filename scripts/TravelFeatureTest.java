package com.baikal.offline;
import java.util.*;
final class TravelFeatureTest {
 static void check(boolean cond,String name){if(!cond)throw new AssertionError(name);System.out.println("PASS "+name);}
 public static void main(String[] args){
  List<PlanStore.Entry> a=PlanStore.defaults();
  check(PlanStore.chooseLodging(a,"2027-01-19").id==2,"Jan 19 Montana check-in");
  check(PlanStore.chooseLodging(a,"2027-01-20").id==3,"Jan 20 hotel switch to Listvyanka");
  check(PlanStore.chooseLodging(a,"2027-01-21").id==4,"Jan 21 hotel switch back to Montana");
  check(PlanStore.chooseLodging(a,"2027-01-23").id==4,"Jan 23 Montana");
  check(!PlanStore.currentLodging(PlanStore.chooseLodging(a,"2027-01-24"),"2027-01-24"),"checkout day not shown as active lodging");
  check(PlanStore.chooseLodging(a,"2026-12-26").id==2,"before trip select next lodging");
  Set<String> f=new HashSet<>(Arrays.asList("food","health"));
  check(TravelNav.visible("food",f)&&TravelNav.visible("health",f),"filter keeps selected categories");
  check(!TravelNav.visible("shop",f)&&!TravelNav.visible("stay",f),"filter hides unselected categories");
  check(TravelNav.visible("place",f),"map place labels remain visible");
  check(PlanStore.chooseLodging(new ArrayList<>(),"2027-01-19")==null,"empty itinerary safe");
 }
}
