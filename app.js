const modal=document.querySelector("#modal"),title=document.querySelector("#modal-title"),copy=document.querySelector("#modal-copy");
const pages={
home:["Inicio","Bienvenido a Yeuri External. Este es tu panel principal."],
aimbot:["Aimbot","Sección informativa del diseño. No incluye asistencia de apuntado ni modificaciones del juego."],
hologram:["Holograma","Aquí puedes presentar información y conceptos visuales de tu proyecto."],
skins:["Skin","Galería visual para mostrar estilos y diseños."],
more:["Otros","Próximamente: novedades y opciones de personalización."],
profile:["Perfil","Perfil local de Yeuri External. La cuenta todavía no está conectada a un servidor."],
support:["Soporte","Añade aquí tus canales oficiales de ayuda cuando estén disponibles."],
settings:["Ajustes","Personaliza el aspecto de tu panel. Esta versión es una demostración local."]
};
function openPage(page){const item=pages[page]||pages.home;title.textContent=item[0];copy.textContent=item[1];modal.hidden=false;document.querySelectorAll(".nav-item").forEach(x=>x.classList.toggle("selected",x.dataset.page===page));}
document.querySelectorAll("[data-page]").forEach(el=>el.addEventListener("click",()=>openPage(el.dataset.page)));
document.querySelector("#close").addEventListener("click",()=>modal.hidden=true);
document.querySelector("#modal-ok").addEventListener("click",()=>modal.hidden=true);
if("serviceWorker" in navigator){window.addEventListener("load",()=>navigator.serviceWorker.register("./sw.js").catch(()=>{}));}
// Sistema de KEY de demostración: almacenamiento local, no autenticación segura.
const gate=document.querySelector("#gate"), creator=document.querySelector("#creator-screen"), app=document.querySelector("#main-app");
const keyInput=document.querySelector("#key-input"), gateMessage=document.querySelector("#gate-message");
const keysKey="yeuri_demo_keys_v1";
const readKeys=()=>{try{return JSON.parse(localStorage.getItem(keysKey)||"[]")}catch{return []}};
document.querySelector("#open-creator").addEventListener("click",()=>{gate.hidden=true;creator.hidden=false});
document.querySelector("#back-gate").addEventListener("click",()=>{creator.hidden=true;gate.hidden=false});
document.querySelector("#generate-key").addEventListener("click",()=>{
  const chars="ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
  const code="YEURI-"+Array.from({length:4},()=>chars[Math.floor(Math.random()*chars.length)]).join("")+"-"+Array.from({length:4},()=>chars[Math.floor(Math.random()*chars.length)]).join("");
  const days=Number(document.querySelector("#key-duration").value);
  const expires=Date.now()+days*86400000;
  const list=readKeys();list.push({code,expires,used:false});localStorage.setItem(keysKey,JSON.stringify(list));
  document.querySelector("#generated-value").textContent=code;
  document.querySelector("#generated").hidden=false;
  document.querySelector("#creator-message").textContent="KEY creada · vence en "+days+" día(s).";
});
document.querySelector("#copy-key").addEventListener("click",async()=>{
  const value=document.querySelector("#generated-value").textContent;
  try{await navigator.clipboard.writeText(value);document.querySelector("#creator-message").textContent="KEY copiada."}
  catch{document.querySelector("#creator-message").textContent="Mantén pulsada la KEY para copiarla."}
});
document.querySelector("#verify-key").addEventListener("click",()=>{
  const value=keyInput.value.trim().toUpperCase();
  const found=readKeys().find(k=>k.code===value&&k.expires>Date.now()&&!k.used);
  if(!found){gateMessage.textContent="KEY inválida o vencida.";return}
  found.used=true;localStorage.setItem(keysKey,JSON.stringify(readKeys().map(k=>k.code===found.code?found:k)));
  gate.hidden=true;app.hidden=false;
});
