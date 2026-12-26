import {LatencyOptimisedTranslator,TranslatorBacking} from './translator.js';
let dataPromise;
const getRegistry=()=>dataPromise??(dataPromise=fetch(new URL('registry.json',import.meta.url)).then(r=>{if(!r.ok)throw new Error('Missing language data');return r.json()}));
class Local extends TranslatorBacking {
 async loadModelRegistery(){
  return [{from:'zh',to:'en'},{from:'en',to:'zh'},{from:'ru',to:'en'},{from:'en',to:'ru'}];
 }
 async loadTranslationModel({from,to}){
  let x=(await getRegistry())[from+to];if(!x)throw Error('No local model');
  const load=async p=>{if(!p)throw Error('Missing model file');const r=await fetch(new URL(p,import.meta.url));if(!r.ok)throw Error('Could not read model');return r.arrayBuffer()};
  const [model,shortlist,vocabs]=await Promise.all([load(x.model),load(x.lex),x.vocab?Promise.all([load(x.vocab)]):Promise.all([load(x.srcvocab),load(x.trgvocab)])]);
  return {model,shortlist,vocabs,config:{}};
 }
}
let current=null, activeId=0;
const common={zhru:{"你好":"Здравствуйте!","您好":"Здравствуйте!","早上好":"Доброе утро!","晚上好":"Добрый вечер!","谢谢":"Спасибо!","非常感谢":"Большое спасибо!","再见":"До свидания!","请帮帮我":"Помогите мне, пожалуйста!","我不会说俄语":"Я не говорю по-русски."},ruzh:{"здравствуйте":"您好！","привет":"你好！","доброе утро":"早上好！","добрый вечер":"晚上好！","спасибо":"谢谢！","большое спасибо":"非常感谢！","до свидания":"再见！"}};
function phrase(text,from,to){const key=text.trim().toLowerCase().replace(/[。！？!?.,，、]+$/g,"").trim();return common[from+to]?.[key];}
async function run(text,from,to,id){
 const direct=phrase(text,from,to);if(direct){window.BaikalNative?.translationResult(id,direct);return direct;}

 if(current){current.delete();current=null;}
 activeId=id;
 const options={pivotLanguage:'en',useNativeIntGemm:false,cacheSize:0};
 const translator=new LatencyOptimisedTranslator(options,new Local(options));current=translator;
 try{
  const response=await translator.translate({text,from,to,html:false});
  if(activeId===id)window.BaikalNative?.translationResult(id,response.target.text);
  return response.target.text;
 }catch(e){
  if(activeId===id)window.BaikalNative?.translationError(id,String(e));
  throw e;
 }finally{
  if(current===translator){translator.delete();current=null;}
 }
}
window.translateOffline=(text,from,to,id)=>run(text,from,to,id).catch(()=>{});
window.testOffline=run;
window.cancelOffline=()=>{activeId++;if(current){current.delete();current=null;}};
getRegistry().then(()=>window.BaikalNative?.engineReady()).catch(e=>window.BaikalNative?.translationError(0,String(e)));
