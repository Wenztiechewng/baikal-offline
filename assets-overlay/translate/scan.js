const base=new URL('../ocr/',import.meta.url);
let ocr=null;
async function scan(lang,id){
 let worker;
 try{
  if(ocr)await ocr.terminate();
  worker=await Tesseract.createWorker(lang==='zh'?'chi_sim+eng':'rus+eng',1,{workerPath:new URL('worker.min.js',base).href,corePath:new URL('tesseract-core-lstm.wasm.js',base).href,langPath:base.href.replace(/\/$/,''),gzip:false,cacheMethod:'none',workerBlobURL:false,logger:m=>{if(m.status==='recognizing text')window.BaikalNative?.scanProgress(id,Math.round(m.progress*100))}});
  ocr=worker;
  await worker.setParameters({tessedit_pageseg_mode:'3'});
  let source=await fetch(new URL('scan-current.jpg?generation='+id,base));if(!source.ok)throw Error('Image not found');
  const r=await worker.recognize(await source.blob());
  window.BaikalNative?.scanResult(id,r.data.text.trim(),Math.round(r.data.confidence));
  return r.data.text;
 }catch(e){window.BaikalNative?.scanError(id,String(e));throw e;}
 finally{if(worker){await worker.terminate();if(ocr===worker)ocr=null;}}
}
window.scanLocal=(lang,id)=>scan(lang,id).catch(()=>{});
window.testScan=scan;
