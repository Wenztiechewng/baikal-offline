package com.baikal.offline;
import android.content.*;import android.database.*;import android.net.Uri;import android.os.*;import android.provider.OpenableColumns;import java.io.*;
public final class ScanPhotoProvider extends ContentProvider{
 static final String AUTHORITY="com.baikal.offline.plus.capture";
 File file(){return new File(getContext().getCacheDir(),"scan-capture.jpg");}
 void check(Uri u){if(!"/capture.jpg".equals(u.getPath())||!AUTHORITY.equals(u.getAuthority()))throw new SecurityException("Unknown capture file");}
 @Override public boolean onCreate(){return true;}
 @Override public ParcelFileDescriptor openFile(Uri u,String mode)throws FileNotFoundException{check(u);return ParcelFileDescriptor.open(file(),ParcelFileDescriptor.parseMode(mode));}
 @Override public String getType(Uri u){check(u);return "image/jpeg";}
 @Override public Cursor query(Uri u,String[] p,String s,String[] a,String order){check(u);String[] columns=p==null?new String[]{OpenableColumns.DISPLAY_NAME,OpenableColumns.SIZE}:p;MatrixCursor c=new MatrixCursor(columns);Object[] values=new Object[columns.length];for(int i=0;i<columns.length;i++)values[i]=columns[i].equals(OpenableColumns.DISPLAY_NAME)?"scan-capture.jpg":columns[i].equals(OpenableColumns.SIZE)?file().length():null;c.addRow(values);return c;}
 @Override public Uri insert(Uri u,ContentValues v){throw new UnsupportedOperationException();}@Override public int update(Uri u,ContentValues v,String w,String[] a){throw new UnsupportedOperationException();}@Override public int delete(Uri u,String w,String[] a){throw new UnsupportedOperationException();}
}
