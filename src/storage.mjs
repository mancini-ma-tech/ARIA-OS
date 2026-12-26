export const REPO='mancini-ma-tech/ARIA-OS';
const states=['Da fare','In corso','Bloccata','Completata'];
const areas=['Core','Installer','Desktop','APT','CI/CD','Documentazione','Release','Hardware'];
const kinds=['attività','test','correzione'];
export function validateItems(items){
 if(!Array.isArray(items)||items.length>200)throw new Error('Il backup deve contenere al massimo 200 attività.');
 const ids=new Set();
 return items.map(i=>{
 if(!i||typeof i.id!=='string'||i.id.length>80||!i.id||ids.has(i.id)||typeof i.title!=='string'||!i.title.trim()||i.title.length>180||!states.includes(i.status)||!areas.includes(i.area)||!kinds.includes(i.kind)||!['Alta','Media','Bassa'].includes(i.priority)||typeof i.notes!=='string'||i.notes.length>5000||typeof i.due!=='string'||(i.due&&!/^\d{4}-\d{2}-\d{2}$/.test(i.due)))throw new Error('Il backup contiene attività non valide.');
 ids.add(i.id);return {id:i.id,title:i.title.trim(),status:i.status,area:i.area,kind:i.kind,priority:i.priority,notes:i.notes,due:i.due};
 });
}
export function parseBackup(text){
 if(text.length>1000000)throw new Error('Il file è troppo grande (massimo 1 MB).');
 let value;try{value=JSON.parse(text)}catch{throw new Error('Il file non è un JSON valido.');}
 if(value?.schema!==1||value.repository!==REPO)throw new Error('Questo backup non appartiene a Genesis Control / ARIA-OS.');
 return validateItems(value.items);
}
export function createBackup(items){return JSON.stringify({schema:1,repository:REPO,exportedAt:new Date().toISOString(),items:validateItems(items)},null,2);}
function open(){return new Promise((resolve,reject)=>{
 const r=indexedDB.open('aria-genesis-control',1);
 r.onupgradeneeded=()=>r.result.createObjectStore('boards');
 r.onsuccess=()=>resolve(r.result);
 r.onerror=()=>reject(new Error('Archivio del browser non disponibile. Consenti il salvataggio dei dati per questo sito.'));
 r.onblocked=()=>reject(new Error('Chiudi le altre schede Genesis Control e riprova.'));
});}
export async function readBoard(){
 const db=await open();try{return await new Promise((resolve,reject)=>{
  const tx=db.transaction('boards','readonly');const r=tx.objectStore('boards').get(REPO);
  tx.oncomplete=()=>resolve(r.result||{items:null,version:0});tx.onerror=()=>reject(new Error('Lettura del workspace non riuscita.'));
 });}finally{db.close();}
}
export async function saveBoard(items,expectedVersion){
 const clean=validateItems(items);const db=await open();try{return await new Promise((resolve,reject)=>{
 const tx=db.transaction('boards','readwrite');const store=tx.objectStore('boards');const r=store.get(REPO);let saved;let failure;
 r.onsuccess=()=>{
  if((r.result?.version||0)!==expectedVersion){failure=new Error('Le attività sono cambiate in un’altra scheda. Ricarica le attività prima di salvare.');tx.abort();return;}
  saved={items:clean,version:expectedVersion+1,updatedAt:new Date().toISOString()};store.put(saved,REPO);
 };
 tx.oncomplete=()=>resolve(saved);
 tx.onabort=()=>reject(failure||new Error('Salvataggio non riuscito. Controlla lo spazio disponibile del browser.'));
 tx.onerror=()=>reject(new Error('Salvataggio non riuscito. Esporta un backup delle attività.'));
 });}finally{db.close();}
}
