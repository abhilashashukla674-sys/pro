<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Happy Teacher's Day — Aditya Sharma Sir</title>
  <style>
    :root{--bg:#0f172a;--card:#0b1220;--accent:#ffb86b}
    html,body{height:100%;margin:0;font-family:Inter,system-ui,Segoe UI,Roboto,Arial}
    body{background:radial-gradient(circle at 10% 10%, #0b1220 0%, #071028 40%, #031022 100%);display:flex;align-items:center;justify-content:center;color:#e6eef8}
    .card{width:920px;max-width:95%;background:linear-gradient(180deg,rgba(255,255,255,0.02),rgba(255,255,255,0.01));border-radius:18px;padding:28px;box-shadow:0 10px 40px rgba(2,6,23,0.7);position:relative;overflow:hidden}
    .header{display:flex;gap:18px;align-items:center}
    .avatar{width:120px;height:120px;border-radius:18px;flex:0 0 120px;background:linear-gradient(180deg,#ffe9c6,#ffb86b);display:grid;place-items:center;color:#111;font-weight:700;font-size:28px}
    h1{margin:0;font-size:28px}
    p.lead{margin:6px 0 16px;color:#d9e6ff}
    .message{background:linear-gradient(90deg,rgba(255,184,107,0.08),rgba(255,184,107,0.03));padding:18px;border-radius:12px}
    .big{font-size:40px;font-weight:800;letter-spacing:0.6px;margin:6px 0}
    .actions{display:flex;gap:10px;margin-top:14px}
    button{background:var(--accent);border:0;padding:10px 14px;border-radius:10px;font-weight:700;cursor:pointer}
    button.secondary{background:transparent;border:1px solid rgba(255,255,255,0.06);color:#cfe6ff}
    .confetti{position:absolute;inset:0;pointer-events:none}
    footer{margin-top:14px;font-size:13px;color:#98b0d6}
    .controls{display:flex;gap:10px;flex-wrap:wrap;margin-top:12px}
    textarea{width:100%;height:74px;border-radius:8px;padding:10px;background:transparent;border:1px solid rgba(255,255,255,0.04);color:inherit}
  </style>
</head>
<body>
  <div class="card" id="card">
    <div class="header">
      <div class="avatar">AS</div>
      <div style="flex:1">
        <h1>Happy Teacher's Day — <span id="teacherName">Aditya Sharma Sir</span> 🎉</h1>
        <p class="lead">A little surprise created with JavaScript to celebrate your teacher. Click play and share the page!</p>
        <div class="message">
          <div class="big">Thank you for guiding us. 🙏</div>
          <div>Dear <strong id="teacherName2">Aditya Sharma Sir</strong>, your teachings light our path. Wishing you a wonderful Teacher's Day filled with joy and appreciation.</div>
        </div>
        <div class="controls">
          <button id="playBtn">Play Surprise</button>
          <button class="secondary" id="downloadBtn">Download HTML</button>
          <button class="secondary" id="copyLinkBtn">Copy Shareable Link (data URL)</button>
          <button class="secondary" id="resetBtn">Reset</button>
        </div>
        <div style="margin-top:10px">
          <textarea id="shareUrl" readonly placeholder="Shareable link will appear here when you click 'Copy Shareable Link'"></textarea>
        </div>
      </div>
    </div>

    <footer>Tip: you can host this single HTML file on GitHub Pages or a GitHub Gist to make it publicly reachable.</footer>

    <canvas class="confetti" id="confettiCanvas"></canvas>
  </div>

  <audio id="applause" src="data:audio/mpeg;base64,//uQZAAAAAAAAAAAAAAAAAAAAAA..." preload="auto"></audio>

<script>
// Small fun script: confetti + typed text + data URL generator
const teacher = 'Aditya Sharma Sir';
document.getElementById('teacherName').textContent = teacher;
document.getElementById('teacherName2').textContent = teacher;

// Confetti (simple particle system)
const canvas = document.getElementById('confettiCanvas');
const ctx = canvas.getContext('2d');
function resize(){canvas.width = canvas.clientWidth; canvas.height = canvas.clientHeight;} window.addEventListener('resize', resize); resize();
let particles = [];
function spawnConfetti(){
  for(let i=0;i<120;i++){
    particles.push({x:Math.random()*canvas.width, y: -Math.random()*200, vx:(Math.random()-0.5)*3, vy:2+Math.random()*4, r:6+Math.random()*6, rot:Math.random()*360, vr:Math.random()*10-5, color:['#ffcc66','#ff6b6b','#6be7ff','#b88cff'][Math.floor(Math.random()*4)]});
  }
}
function frame(){
  ctx.clearRect(0,0,canvas.width,canvas.height);
  for(let i=particles.length-1;i>=0;i--){
    const p = particles[i]; p.x += p.vx; p.y += p.vy; p.rot += p.vr; p.vy += 0.03;
    ctx.save(); ctx.translate(p.x,p.y); ctx.rotate(p.rot*Math.PI/180);
    ctx.fillStyle = p.color; ctx.fillRect(-p.r/2, -p.r/2, p.r, p.r*0.6);
    ctx.restore();
    if(p.y>canvas.height+50) particles.splice(i,1);
  }
  requestAnimationFrame(frame);
}
frame();

// Play Surprise
document.getElementById('playBtn').addEventListener('click', ()=>{
  spawnConfetti();
  // tiny typed message effect
  const msgEl = document.querySelector('.big');
  const text = `Happy Teacher's Day, ${teacher}!`;
  let i = 0; msgEl.textContent='';
  const id = setInterval(()=>{ msgEl.textContent += text[i++]; if(i>=text.length) clearInterval(id); }, 45);
  // optional applause sound if audio was embedded
  const audio = document.getElementById('applause');
  try{audio.play().catch(()=>{});}catch(e){}
});

// Download HTML
document.getElementById('downloadBtn').addEventListener('click', ()=>{
  const html = `<!doctype html>\n${document.documentElement.outerHTML}`;
  const blob = new Blob([html], {type:'text/html'});
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a'); a.href=url; a.download='happy-teachers-day-aditya-sharma.html'; document.body.appendChild(a); a.click(); a.remove();
});

// Copy shareable data URL (base64)
function toBase64(str){return btoa(unescape(encodeURIComponent(str)))}
document.getElementById('copyLinkBtn').addEventListener('click', async ()=>{
  const doctype = '<!doctype html>\n';
  const html = doctype + document.documentElement.outerHTML;
  const b64 = toBase64(html);
  const dataUrl = 'data:text/html;base64,' + b64;
  // Put into textarea so user can inspect/copy
  const ta = document.getElementById('shareUrl'); ta.value = dataUrl;
  try{
    await navigator.clipboard.writeText(dataUrl);
    ta.value = dataUrl;
    alert('Shareable data URL copied to clipboard. Paste it in a browser address bar to open.');
  }catch(e){
    ta.select(); document.execCommand('copy'); alert('Copied to clipboard.');
  }
});

// Reset
document.getElementById('resetBtn').addEventListener('click', ()=>{
  document.querySelector('.big').textContent = 'Thank you for guiding us. 🙏';
  particles = [];
});

</script>
</body>
</html>
