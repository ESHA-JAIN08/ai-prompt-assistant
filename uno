<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Brainies — Adaptive Learning for Every Student</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800;900&family=Lora:ital,wght@0,400;0,600;1,400&display=swap" rel="stylesheet">
<style>
*,*::before,*::after{box-sizing:border-box;margin:0;padding:0}

:root {
  --bg:#0a0f1a;
  --bg2:#111827;
  --bg3:#1a2235;
  --card:#151e2e;
  --border:rgba(255,255,255,0.07);
  --border2:rgba(255,255,255,0.14);
  --text:#e8f0fe;
  --text2:#8fa3c0;
  --text3:#c5d5ea;
  --green:#1db954;
  --green2:#15803d;
  --gold:#f5c518;
  --gold2:#d4a017;
  --blue:#3b82f6;
  --purple:#8b5cf6;
  --coral:#f97316;
  --pink:#ec4899;
  --radius:18px;
  --radius-sm:10px;
  --font:'Outfit',sans-serif;
  --font-size:16px;
  --line-height:1.7;
  --spacing:normal;
  --transition:all 0.35s cubic-bezier(0.4,0,0.2,1);
}

/* ── DYSLEXIC MODE ── */
body.mode-dyslexic {
  --bg:#fffef5; --bg2:#fff9e6; --bg3:#fffce8;
  --card:#ffffff; --text:#1a1a1a; --text2:#444;
  --border:rgba(0,0,0,0.1); --border2:rgba(0,0,0,0.2);
  --font-size:19px; --line-height:2.2; --spacing:0.08em;
  font-family:'OpenDyslexic','Courier New',monospace !important;
}
body.mode-dyslexic * { font-family:'OpenDyslexic','Courier New',monospace !important; letter-spacing:0.08em !important; word-spacing:0.2em !important; }
body.mode-dyslexic .hero-bg { background: linear-gradient(135deg,#fff9e6,#e8f4e8) !important; }

/* ── ADHD MODE ── */
body.mode-adhd {
  --bg:#f8fafc; --bg2:#f1f5f9; --bg3:#e2e8f0;
  --card:#ffffff; --text:#0f172a; --text2:#475569;
  --border:rgba(0,0,0,0.08); --border2:rgba(0,0,0,0.15);
}
body.mode-adhd .hero-decorations,
body.mode-adhd .floating-icons,
body.mode-adhd .bg-pattern { display:none !important; }
body.mode-adhd .feature-card img,
body.mode-adhd .lesson-image { display:none !important; }
body.mode-adhd * { animation:none !important; transition:none !important; }

/* ── BLIND MODE ── */
body.mode-blind {
  --bg:#000000; --bg2:#0a0a0a; --bg3:#111111;
  --card:#1a1a1a; --text:#ffffff; --text2:#cccccc;
  --border:rgba(255,255,255,0.3); --border2:rgba(255,255,255,0.5);
  --font-size:20px; --line-height:1.9;
}
body.mode-blind button,body.mode-blind a,body.mode-blind .profile-card {
  outline:3px solid #fff !important; outline-offset:4px;
}
body.mode-blind .navbar { border-bottom:2px solid #fff !important; }

/* ── MOTOR MODE ── */
body.mode-motor {
  --font-size:18px;
}
body.mode-motor button,
body.mode-motor .nav-btn,
body.mode-motor .profile-card,
body.mode-motor a { min-height:64px !important; min-width:64px !important; font-size:18px !important; }
body.mode-motor .profile-card { padding:2rem !important; }

/* ── HIGH CONTRAST ── */
body.mode-contrast {
  --bg:#000; --bg2:#111; --card:#000;
  --text:#ffff00; --text2:#ffffff;
  --border:rgba(255,255,0,0.5); --green:#00ff00;
}

body {
  font-family: var(--font);
  font-size: var(--font-size);
  line-height: var(--line-height);
  background: var(--bg);
  color: var(--text);
  transition: background 0.4s, color 0.4s;
  min-height: 100vh;
  overflow-x: hidden;
}

/* ── NAVBAR ── */
.navbar {
  position: fixed; top:0; left:0; right:0; z-index:100;
  display:flex; align-items:center; justify-content:space-between;
  padding: 0.9rem 2rem;
  background: rgba(10,15,26,0.85);
  backdrop-filter: blur(20px);
  border-bottom: 1px solid var(--border);
}
.navbar-logo {
  font-size:1.5rem; font-weight:800; letter-spacing:-0.02em;
  background: linear-gradient(135deg, var(--green), var(--gold));
  -webkit-background-clip:text; -webkit-text-fill-color:transparent;
  background-clip:text;
}
.navbar-actions { display:flex; align-items:center; gap:0.75rem; }
.nav-btn {
  padding:0.45rem 1rem; border-radius:8px; border:1px solid var(--border2);
  background:var(--bg3); color:var(--text); font-family:var(--font);
  font-size:0.85rem; font-weight:500; cursor:pointer;
  transition:var(--transition); text-decoration:none; display:inline-flex; align-items:center; gap:0.4rem;
}
.nav-btn:hover { background:var(--green); border-color:var(--green); color:#fff; }
.nav-btn.active { background:var(--green); border-color:var(--green); color:#fff; }
#tts-toggle { background:var(--bg3); }
#tts-toggle.speaking { background:var(--coral); border-color:var(--coral); color:#fff; animation:pulse 1s infinite; }
@keyframes pulse { 0%,100%{opacity:1} 50%{opacity:0.7} }

/* ── HERO ── */
.hero {
  min-height:100vh; display:flex; flex-direction:column;
  align-items:center; justify-content:center;
  padding: 6rem 2rem 4rem;
  position:relative; overflow:hidden;
}
.hero-bg {
  position:absolute; inset:0;
  background: radial-gradient(ellipse 80% 60% at 50% 0%, rgba(29,185,84,0.12) 0%, transparent 60%),
              radial-gradient(ellipse 60% 50% at 80% 80%, rgba(59,130,246,0.08) 0%, transparent 50%),
              radial-gradient(ellipse 40% 40% at 10% 70%, rgba(245,197,24,0.06) 0%, transparent 50%);
}
.bg-pattern {
  position:absolute; inset:0; opacity:0.03;
  background-image: radial-gradient(circle, #fff 1px, transparent 1px);
  background-size: 32px 32px;
}
.hero-badge {
  display:inline-flex; align-items:center; gap:0.5rem;
  padding:0.4rem 1rem; border-radius:50px;
  background: rgba(29,185,84,0.1); border:1px solid rgba(29,185,84,0.3);
  color:var(--green); font-size:0.8rem; font-weight:600;
  text-transform:uppercase; letter-spacing:0.08em;
  margin-bottom:1.5rem;
  animation: fadeUp 0.6s ease both;
}
.hero-title {
  font-size:clamp(2.8rem,7vw,5.5rem); font-weight:900;
  line-height:1.05; text-align:center; letter-spacing:-0.03em;
  max-width:900px; position:relative;
  animation: fadeUp 0.6s 0.1s ease both;
}
.hero-title .accent {
  background: linear-gradient(135deg, var(--green), var(--gold));
  -webkit-background-clip:text; -webkit-text-fill-color:transparent;
  background-clip:text;
}
.hero-subtitle {
  font-size:1.15rem; color:var(--text2); text-align:center;
  max-width:580px; margin:1.5rem auto 0;
  animation: fadeUp 0.6s 0.2s ease both;
}
.hero-stats {
  display:flex; gap:2.5rem; margin-top:2.5rem;
  animation: fadeUp 0.6s 0.3s ease both;
}
.stat { text-align:center; }
.stat-num { font-size:1.8rem; font-weight:800; color:var(--green); }
.stat-label { font-size:0.78rem; color:var(--text2); text-transform:uppercase; letter-spacing:0.06em; }
.hero-cta {
  display:flex; gap:1rem; margin-top:2.5rem; flex-wrap:wrap; justify-content:center;
  animation: fadeUp 0.6s 0.4s ease both;
}
.btn-primary {
  padding:0.9rem 2rem; border-radius:12px; border:none;
  background: linear-gradient(135deg, var(--green), #15803d);
  color:#fff; font-family:var(--font); font-size:1rem; font-weight:700;
  cursor:pointer; transition:var(--transition); text-decoration:none;
  display:inline-flex; align-items:center; gap:0.5rem;
  box-shadow: 0 8px 32px rgba(29,185,84,0.3);
}
.btn-primary:hover { transform:translateY(-2px); box-shadow:0 12px 40px rgba(29,185,84,0.4); }
.btn-secondary {
  padding:0.9rem 2rem; border-radius:12px;
  border:1px solid var(--border2); background:var(--bg3);
  color:var(--text); font-family:var(--font); font-size:1rem; font-weight:600;
  cursor:pointer; transition:var(--transition); text-decoration:none;
  display:inline-flex; align-items:center; gap:0.5rem;
}
.btn-secondary:hover { border-color:var(--green); color:var(--green); }

@keyframes fadeUp { from{opacity:0;transform:translateY(24px)} to{opacity:1;transform:translateY(0)} }

/* ── PROFILE SELECTOR ── */
.section { padding:5rem 2rem; max-width:1200px; margin:0 auto; }
.section-label {
  font-size:0.75rem; font-weight:700; text-transform:uppercase; letter-spacing:0.12em;
  color:var(--green); margin-bottom:0.75rem;
}
.section-title { font-size:clamp(1.8rem,4vw,2.8rem); font-weight:800; letter-spacing:-0.02em; line-height:1.15; }
.section-sub { color:var(--text2); margin-top:0.75rem; font-size:1rem; }

.profiles-grid {
  display:grid; grid-template-columns:repeat(auto-fit,minmax(200px,1fr));
  gap:1.25rem; margin-top:2.5rem;
}
.profile-card {
  padding:1.75rem 1.5rem; border-radius:var(--radius);
  border:2px solid var(--border); background:var(--card);
  cursor:pointer; transition:var(--transition);
  display:flex; flex-direction:column; align-items:flex-start; gap:1rem;
  position:relative; overflow:hidden;
}
.profile-card::before {
  content:''; position:absolute; inset:0; opacity:0;
  transition:var(--transition);
}
.profile-card:hover { transform:translateY(-4px); border-color:var(--card-color,var(--green)); }
.profile-card:hover::before { opacity:0.06; background:var(--card-color,var(--green)); }
.profile-card.active { border-color:var(--card-color,var(--green)); background:rgba(255,255,255,0.03); }
.profile-card.active .profile-icon { background:var(--card-color,var(--green)); }
.profile-icon {
  width:52px; height:52px; border-radius:14px;
  display:flex; align-items:center; justify-content:center;
  font-size:1.5rem; background:var(--bg3);
  transition:var(--transition);
}
.profile-name { font-size:1.05rem; font-weight:700; }
.profile-desc { font-size:0.82rem; color:var(--text2); line-height:1.5; }
.profile-tag {
  font-size:0.7rem; font-weight:600; padding:0.25rem 0.6rem;
  border-radius:50px; background:rgba(255,255,255,0.06);
  color:var(--text2); text-transform:uppercase; letter-spacing:0.06em;
}

/* ── FEATURES SECTION ── */
.features-grid {
  display:grid; grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
  gap:1.5rem; margin-top:3rem;
}
.feature-card {
  padding:2rem; border-radius:var(--radius); border:1px solid var(--border);
  background:var(--card); transition:var(--transition);
  position:relative; overflow:hidden;
}
.feature-card:hover { border-color:var(--border2); transform:translateY(-2px); }
.feature-card::after {
  content:''; position:absolute; bottom:0; left:0; right:0; height:2px;
  background:linear-gradient(90deg,var(--feat-color,var(--green)),transparent);
  opacity:0; transition:var(--transition);
}
.feature-card:hover::after { opacity:1; }
.feat-icon {
  width:48px; height:48px; border-radius:12px;
  display:flex; align-items:center; justify-content:center;
  font-size:1.4rem; margin-bottom:1.25rem;
  background:rgba(255,255,255,0.04);
}
.feat-title { font-size:1.05rem; font-weight:700; margin-bottom:0.5rem; }
.feat-desc { font-size:0.88rem; color:var(--text2); line-height:1.65; }
.feat-badge {
  display:inline-block; margin-top:1rem;
  font-size:0.72rem; font-weight:600; padding:0.2rem 0.6rem;
  border-radius:50px; text-transform:uppercase; letter-spacing:0.06em;
}

/* ── DEMO SECTION ── */
.demo-box {
  background:var(--card); border:1px solid var(--border); border-radius:var(--radius);
  padding:2.5rem; margin-top:2.5rem;
}
.demo-tabs { display:flex; gap:0.5rem; margin-bottom:2rem; flex-wrap:wrap; }
.demo-tab {
  padding:0.5rem 1.2rem; border-radius:8px; border:1px solid var(--border2);
  background:transparent; color:var(--text2); font-family:var(--font);
  font-size:0.88rem; font-weight:600; cursor:pointer; transition:var(--transition);
}
.demo-tab.active { background:var(--green); border-color:var(--green); color:#fff; }
.demo-panel { display:none; }
.demo-panel.active { display:block; }
.demo-textarea {
  width:100%; padding:1rem; border-radius:10px;
  border:1px solid var(--border2); background:var(--bg3);
  color:var(--text); font-family:var(--font); font-size:0.95rem;
  resize:vertical; min-height:100px; transition:var(--transition);
}
.demo-textarea:focus { outline:none; border-color:var(--green); }
.demo-row { display:flex; gap:0.75rem; margin-top:0.75rem; flex-wrap:wrap; align-items:center; }
.demo-result {
  margin-top:1rem; padding:1.25rem; border-radius:10px;
  background:var(--bg3); border:1px solid var(--border);
  font-size:0.95rem; line-height:1.75; min-height:60px;
  color:var(--text); display:none;
}
.demo-result.show { display:block; }
.lang-select {
  padding:0.5rem 0.75rem; border-radius:8px; border:1px solid var(--border2);
  background:var(--bg3); color:var(--text); font-family:var(--font); font-size:0.88rem;
}
.loading { color:var(--text2); font-style:italic; }
.timer-display {
  text-align:center; padding:2rem;
}
.timer-clock {
  font-size:4rem; font-weight:800; letter-spacing:-0.03em;
  color:var(--green); font-variant-numeric:tabular-nums;
}
.timer-label { color:var(--text2); font-size:0.9rem; margin-top:0.5rem; }
.timer-btns { display:flex; gap:0.75rem; justify-content:center; margin-top:1.5rem; }
.progress-bar-wrap { background:var(--bg3); border-radius:50px; height:6px; margin-top:1rem; }
.progress-bar { height:6px; border-radius:50px; background:linear-gradient(90deg,var(--green),var(--gold)); width:0%; transition:width 0.5s; }

/* ── GAMIFICATION ── */
.badges-grid { display:flex; gap:1rem; flex-wrap:wrap; margin-top:1.5rem; }
.badge-item {
  display:flex; flex-direction:column; align-items:center; gap:0.4rem;
  padding:1rem 1.25rem; border-radius:12px; border:1px solid var(--border);
  background:var(--card); min-width:80px; transition:var(--transition);
}
.badge-item.earned { border-color:var(--gold); background:rgba(245,197,24,0.06); }
.badge-icon { font-size:1.8rem; filter:grayscale(1) opacity(0.4); }
.badge-item.earned .badge-icon { filter:none; }
.badge-label { font-size:0.72rem; font-weight:600; color:var(--text2); text-align:center; }
.badge-item.earned .badge-label { color:var(--gold); }
.points-display {
  display:flex; align-items:center; gap:1rem;
  padding:1.25rem 1.75rem; border-radius:12px;
  background:linear-gradient(135deg,rgba(29,185,84,0.1),rgba(245,197,24,0.08));
  border:1px solid rgba(29,185,84,0.2);
}
.points-num { font-size:2.5rem; font-weight:800; color:var(--green); }
.streak-num { font-size:2.5rem; font-weight:800; color:var(--gold); }

/* ── VOICE WIDGET ── */
.voice-widget {
  display:flex; flex-direction:column; align-items:center; gap:1.5rem;
  padding:2.5rem; background:var(--card); border-radius:var(--radius);
  border:1px solid var(--border); margin-top:2.5rem;
}
.mic-btn {
  width:80px; height:80px; border-radius:50%; border:none;
  background:linear-gradient(135deg,var(--green),#15803d);
  color:#fff; font-size:2rem; cursor:pointer;
  display:flex; align-items:center; justify-content:center;
  transition:var(--transition);
  box-shadow:0 8px 32px rgba(29,185,84,0.35);
}
.mic-btn:hover { transform:scale(1.08); }
.mic-btn.listening { background:linear-gradient(135deg,var(--coral),#c2410c); animation:micpulse 1s infinite; }
@keyframes micpulse { 0%,100%{box-shadow:0 8px 32px rgba(249,115,22,0.35)} 50%{box-shadow:0 8px 48px rgba(249,115,22,0.7)} }
.voice-status { font-size:0.9rem; color:var(--text2); }
.voice-transcript {
  padding:1rem 1.5rem; border-radius:10px; background:var(--bg3);
  min-width:300px; text-align:center; font-size:0.95rem; border:1px solid var(--border);
}
.voice-commands {
  display:grid; grid-template-columns:repeat(2,1fr); gap:0.5rem; width:100%; max-width:400px;
}
.cmd-chip {
  padding:0.4rem 0.75rem; border-radius:8px; background:var(--bg3);
  border:1px solid var(--border); font-size:0.78rem; color:var(--text2);
  text-align:center;
}

/* ── TEACHER DASHBOARD PREVIEW ── */
.dashboard-preview {
  background:var(--card); border-radius:var(--radius); border:1px solid var(--border);
  overflow:hidden; margin-top:2.5rem;
}
.dash-header {
  padding:1.25rem 1.75rem; border-bottom:1px solid var(--border);
  display:flex; align-items:center; justify-content:space-between;
}
.dash-title { font-size:1rem; font-weight:700; }
.dash-body { padding:1.75rem; }
.dash-stats { display:grid; grid-template-columns:repeat(auto-fit,minmax(140px,1fr)); gap:1rem; }
.dash-stat {
  padding:1.25rem; border-radius:12px; background:var(--bg3);
  border:1px solid var(--border);
}
.dash-stat-num { font-size:1.8rem; font-weight:800; }
.dash-stat-label { font-size:0.75rem; color:var(--text2); margin-top:0.25rem; text-transform:uppercase; letter-spacing:0.06em; }
.students-table { width:100%; border-collapse:collapse; margin-top:1.5rem; font-size:0.88rem; }
.students-table th { text-align:left; padding:0.6rem 0.75rem; color:var(--text2); font-weight:600; font-size:0.75rem; text-transform:uppercase; letter-spacing:0.06em; border-bottom:1px solid var(--border); }
.students-table td { padding:0.75rem 0.75rem; border-bottom:1px solid var(--border); }
.students-table tr:last-child td { border-bottom:none; }
.status-dot { width:8px; height:8px; border-radius:50%; display:inline-block; margin-right:0.4rem; }
.status-dot.green { background:var(--green); }
.status-dot.red { background:#ef4444; }
.status-dot.yellow { background:var(--gold); }
.progress-mini { width:80px; height:6px; background:var(--bg); border-radius:50px; display:inline-block; vertical-align:middle; }
.progress-mini-fill { height:6px; border-radius:50px; background:linear-gradient(90deg,var(--green),var(--gold)); }
.alert-row { background:rgba(239,68,68,0.06) !important; }
.alert-badge { font-size:0.7rem; padding:0.15rem 0.5rem; border-radius:50px; background:rgba(239,68,68,0.15); color:#ef4444; font-weight:600; }

/* ── FOOTER ── */
.footer {
  border-top:1px solid var(--border); padding:3rem 2rem;
  text-align:center; color:var(--text2); font-size:0.85rem;
}
.footer-logo {
  font-size:1.4rem; font-weight:800;
  background:linear-gradient(135deg,var(--green),var(--gold));
  -webkit-background-clip:text; -webkit-text-fill-color:transparent;
  background-clip:text; margin-bottom:0.75rem;
}

/* ── ACCESSIBILITY TOOLBAR ── */
.a11y-toolbar {
  position:fixed; bottom:1.5rem; right:1.5rem; z-index:200;
  display:flex; flex-direction:column; gap:0.5rem; align-items:flex-end;
}
.a11y-btn {
  width:44px; height:44px; border-radius:50%; border:1px solid var(--border2);
  background:var(--bg2); color:var(--text); font-size:1.1rem;
  cursor:pointer; display:flex; align-items:center; justify-content:center;
  transition:var(--transition); backdrop-filter:blur(10px);
  box-shadow:0 4px 16px rgba(0,0,0,0.3);
}
.a11y-btn:hover { background:var(--green); border-color:var(--green); color:#fff; transform:scale(1.1); }
.a11y-btn.active { background:var(--green); border-color:var(--green); color:#fff; }
.a11y-label { font-size:0.7rem; color:var(--text2); text-align:right; }

/* ── OCR SECTION ── */
.upload-zone {
  border:2px dashed var(--border2); border-radius:var(--radius);
  padding:3rem; text-align:center; cursor:pointer;
  transition:var(--transition); background:var(--bg3);
}
.upload-zone:hover { border-color:var(--green); background:rgba(29,185,84,0.04); }
.upload-zone-icon { font-size:2.5rem; margin-bottom:1rem; }
.upload-zone-text { color:var(--text2); font-size:0.9rem; }

/* ── RESPONSIVE ── */
@media(max-width:640px) {
  .navbar { padding:0.75rem 1rem; }
  .hero { padding:5rem 1rem 3rem; }
  .hero-stats { gap:1.5rem; }
  .section { padding:3rem 1rem; }
  .profiles-grid { grid-template-columns:repeat(2,1fr); }
  .features-grid { grid-template-columns:1fr; }
  .voice-commands { grid-template-columns:1fr; }
  .a11y-toolbar { bottom:1rem; right:1rem; }
}
</style>
</head>
<body>

<!-- BLIND ONBOARDING OVERLAY — shown only when no profile is saved -->
<div id="blind-onboarding" role="dialog" aria-modal="true" aria-labelledby="onboarding-title" style="display:none;position:fixed;inset:0;z-index:9999;background:#000;color:#fff;padding:2rem;flex-direction:column;align-items:center;justify-content:center;gap:1.5rem;">
  <h1 id="onboarding-title" style="font-size:2rem;font-weight:800;text-align:center;max-width:600px;line-height:1.3;">Welcome to Brainies</h1>
  <p id="onboarding-status" aria-live="assertive" style="font-size:1.2rem;color:#ccc;text-align:center;max-width:500px;min-height:2rem;"></p>
  <div id="mic-pulse" style="display:none;width:80px;height:80px;border-radius:50%;background:#1db954;align-items:center;justify-content:center;font-size:2rem;animation:blink 1s infinite;">🎙️</div>
  <div id="onboarding-options" role="radiogroup" aria-label="Choose your accessibility profile" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(160px,1fr));gap:1rem;width:100%;max-width:700px;margin-top:1rem;">
    <button data-profile="blind" class="ob-opt" style="padding:1.25rem;border-radius:14px;border:2px solid rgba(255,255,255,0.2);background:#111;color:#fff;font-size:1rem;font-weight:700;cursor:pointer;display:flex;flex-direction:column;align-items:center;gap:0.5rem;transition:all 0.2s;" aria-label="Blind or visually impaired" tabindex="0">
      <span style="font-size:2rem;">👁️</span><span>Blind</span><span style="font-size:0.72rem;color:#aaa;font-weight:400;">Say "blind"</span>
    </button>
    <button data-profile="dyslexic" class="ob-opt" style="padding:1.25rem;border-radius:14px;border:2px solid rgba(255,255,255,0.2);background:#111;color:#fff;font-size:1rem;font-weight:700;cursor:pointer;display:flex;flex-direction:column;align-items:center;gap:0.5rem;transition:all 0.2s;" aria-label="Dyslexic" tabindex="0">
      <span style="font-size:2rem;">📖</span><span>Dyslexic</span><span style="font-size:0.72rem;color:#aaa;font-weight:400;">Say "dyslexic"</span>
    </button>
    <button data-profile="adhd" class="ob-opt" style="padding:1.25rem;border-radius:14px;border:2px solid rgba(255,255,255,0.2);background:#111;color:#fff;font-size:1rem;font-weight:700;cursor:pointer;display:flex;flex-direction:column;align-items:center;gap:0.5rem;transition:all 0.2s;" aria-label="ADHD" tabindex="0">
      <span style="font-size:2rem;">🎯</span><span>ADHD</span><span style="font-size:0.72rem;color:#aaa;font-weight:400;">Say "ADHD"</span>
    </button>
    <button data-profile="deaf" class="ob-opt" style="padding:1.25rem;border-radius:14px;border:2px solid rgba(255,255,255,0.2);background:#111;color:#fff;font-size:1rem;font-weight:700;cursor:pointer;display:flex;flex-direction:column;align-items:center;gap:0.5rem;transition:all 0.2s;" aria-label="Deaf or hard of hearing" tabindex="0">
      <span style="font-size:2rem;">🤟</span><span>Deaf</span><span style="font-size:0.72rem;color:#aaa;font-weight:400;">Say "deaf"</span>
    </button>
    <button data-profile="motor" class="ob-opt" style="padding:1.25rem;border-radius:14px;border:2px solid rgba(255,255,255,0.2);background:#111;color:#fff;font-size:1rem;font-weight:700;cursor:pointer;display:flex;flex-direction:column;align-items:center;gap:0.5rem;transition:all 0.2s;" aria-label="Motor impaired" tabindex="0">
      <span style="font-size:2rem;">🖐️</span><span>Motor</span><span style="font-size:0.72rem;color:#aaa;font-weight:400;">Say "motor"</span>
    </button>
    <button data-profile="default" class="ob-opt" style="padding:1.25rem;border-radius:14px;border:2px solid rgba(255,255,255,0.2);background:#111;color:#fff;font-size:1rem;font-weight:700;cursor:pointer;display:flex;flex-direction:column;align-items:center;gap:0.5rem;transition:all 0.2s;" aria-label="Standard, no specific condition" tabindex="0">
      <span style="font-size:2rem;">✨</span><span>Standard</span><span style="font-size:0.72rem;color:#aaa;font-weight:400;">Say "standard"</span>
    </button>
  </div>
  <p style="font-size:0.85rem;color:#666;text-align:center;margin-top:0.5rem;">Use Tab to cycle options · Enter to select · Or just say your condition</p>
  <button onclick="dismissOnboarding()" style="margin-top:1rem;padding:0.6rem 1.5rem;border-radius:8px;border:1px solid #444;background:transparent;color:#888;cursor:pointer;font-size:0.85rem;">Skip — I'll choose manually below</button>
</div>
<style>
@keyframes blink{0%,100%{opacity:1;transform:scale(1)}50%{opacity:0.7;transform:scale(1.1)}}
.ob-opt:hover,.ob-opt:focus{border-color:#1db954!important;background:#0a2a14!important;outline:none;}
.ob-opt.ob-focused{border-color:#f5c518!important;background:#1a1500!important;}
</style>
<!-- Screen-reader-only live region for announcements -->
<div id="sr-announce" aria-live="assertive" aria-atomic="true" style="position:absolute;left:-9999px;width:1px;height:1px;overflow:hidden;"></div>


<!-- NAVBAR -->
<nav class="navbar" role="navigation" aria-label="Main navigation">
  <div class="navbar-logo">🧠 Brainies</div>
  <div class="navbar-actions">
    <button class="nav-btn" id="tts-toggle" onclick="toggleTTS()" title="Text to speech" aria-label="Toggle text to speech">🔊 Read aloud</button>
    <a href="lesson.html" class="nav-btn">📚 Lessons</a>
    <a href="dashboard.html" class="nav-btn">📊 Dashboard</a>
    <button class="nav-btn active" onclick="document.getElementById('profile-section').scrollIntoView({behavior:'smooth'})">Choose profile</button>
  </div>
</nav>

<!-- HERO -->
<section class="hero" aria-label="Hero section">
  <div class="hero-bg"></div>
  <div class="bg-pattern"></div>
  <div class="hero-badge">✨ Datathon 2026 — Team Brainies</div>
  <h1 class="hero-title">Learning that <span class="accent">adapts</span><br/>to every student</h1>
  <p class="hero-subtitle">AI-powered adaptive learning for blind, dyslexic, ADHD, deaf, and motor-impaired students. 100% free. Works on any device.</p>
  <div class="hero-stats">
    <div class="stat"><div class="stat-num">70M+</div><div class="stat-label">Students with disabilities in India</div></div>
    <div class="stat"><div class="stat-num">&lt;5%</div><div class="stat-label">Have access to adaptive tools</div></div>
    <div class="stat"><div class="stat-num">₹0</div><div class="stat-label">Cost to use Brainies</div></div>
  </div>
  <div class="hero-cta">
    <button class="btn-primary" onclick="document.getElementById('profile-section').scrollIntoView({behavior:'smooth'})">🚀 Choose your profile</button>
    <a href="lesson.html" class="btn-secondary">📖 Try a lesson</a>
  </div>
</section>

<!-- PROFILE SELECTOR -->
<section class="section" id="profile-section" aria-label="Choose accessibility profile">
  <div class="section-label">Step 1</div>
  <h2 class="section-title">Choose your learning profile</h2>
  <p class="section-sub">The app instantly adapts its interface, font, colors, and features to your needs.</p>

  <div class="profiles-grid" role="radiogroup" aria-label="Accessibility profiles">
    <div class="profile-card" style="--card-color:#3b82f6" data-mode="blind" onclick="setProfile('blind',this)" role="radio" tabindex="0" aria-checked="false" onkeydown="if(event.key==='Enter'||event.key===' ')setProfile('blind',this)">
      <div class="profile-icon" aria-hidden="true">👁️</div>
      <div>
        <div class="profile-name">Blind / Low Vision</div>
        <div class="profile-desc">High contrast, large text, full screen reader support, voice navigation</div>
      </div>
      <div class="profile-tag">Screen reader ready</div>
    </div>
    <div class="profile-card" style="--card-color:#f59e0b" data-mode="dyslexic" onclick="setProfile('dyslexic',this)" role="radio" tabindex="0" aria-checked="false" onkeydown="if(event.key==='Enter'||event.key===' ')setProfile('dyslexic',this)">
      <div class="profile-icon" aria-hidden="true">📖</div>
      <div>
        <div class="profile-name">Dyslexia</div>
        <div class="profile-desc">OpenDyslexic font, increased spacing, cream background, AI text simplification</div>
      </div>
      <div class="profile-tag">OpenDyslexic font</div>
    </div>
    <div class="profile-card" style="--card-color:#8b5cf6" data-mode="adhd" onclick="setProfile('adhd',this)" role="radio" tabindex="0" aria-checked="false" onkeydown="if(event.key==='Enter'||event.key===' ')setProfile('adhd',this)">
      <div class="profile-icon" aria-hidden="true">🎯</div>
      <div>
        <div class="profile-name">ADHD</div>
        <div class="profile-desc">Distraction-free mode, focus timer, no animations, clean layout</div>
      </div>
      <div class="profile-tag">Focus mode</div>
    </div>
    <div class="profile-card" style="--card-color:#ec4899" data-mode="deaf" onclick="setProfile('deaf',this)" role="radio" tabindex="0" aria-checked="false" onkeydown="if(event.key==='Enter'||event.key===' ')setProfile('deaf',this)">
      <div class="profile-icon" aria-hidden="true">🤟</div>
      <div>
        <div class="profile-name">Deaf / Hard of Hearing</div>
        <div class="profile-desc">Visual alerts, captions, no audio dependency, sign language links</div>
      </div>
      <div class="profile-tag">Visual first</div>
    </div>
    <div class="profile-card" style="--card-color:#1db954" data-mode="motor" onclick="setProfile('motor',this)" role="radio" tabindex="0" aria-checked="false" onkeydown="if(event.key==='Enter'||event.key===' ')setProfile('motor',this)">
      <div class="profile-icon" aria-hidden="true">🖐️</div>
      <div>
        <div class="profile-name">Motor Impaired</div>
        <div class="profile-desc">Large tap targets, keyboard navigation only, voice control, minimal clicking</div>
      </div>
      <div class="profile-tag">Keyboard friendly</div>
    </div>
    <div class="profile-card" style="--card-color:#14b8a6" data-mode="default" onclick="setProfile('default',this)" role="radio" tabindex="0" aria-checked="false" onkeydown="if(event.key==='Enter'||event.key===' ')setProfile('default',this)">
      <div class="profile-icon" aria-hidden="true">✨</div>
      <div>
        <div class="profile-name">Standard</div>
        <div class="profile-desc">Default experience with all features available</div>
      </div>
      <div class="profile-tag">All features</div>
    </div>
  </div>
</section>

<!-- FEATURES -->
<section class="section" aria-label="Features">
  <div class="section-label">What Brainies does</div>
  <h2 class="section-title">12 features. Zero cost.</h2>
  <p class="section-sub">Every feature built with free APIs. Deployable on any device, including ₹8,000 smartphones.</p>

  <div class="features-grid">
    <div class="feature-card" style="--feat-color:#3b82f6">
      <div class="feat-icon">🎙️</div>
      <div class="feat-title">Voice Navigation</div>
      <div class="feat-desc">Say "next lesson", "read this", "translate to Hindi" — full hands-free control using Web Speech API with Indian accent support.</div>
      <span class="feat-badge" style="background:rgba(59,130,246,0.1);color:#3b82f6">Browser native</span>
    </div>
    <div class="feature-card" style="--feat-color:#f59e0b">
      <div class="feat-icon">🔤</div>
      <div class="feat-title">AI Text Simplifier</div>
      <div class="feat-desc">Paste any complex paragraph. Our Python backend calls Hugging Face AI to rewrite it at a grade-5 reading level instantly.</div>
      <span class="feat-badge" style="background:rgba(245,158,11,0.1);color:#f59e0b">Hugging Face AI</span>
    </div>
    <div class="feature-card" style="--feat-color:#1db954">
      <div class="feat-icon">🌐</div>
      <div class="feat-title">6-Language Translation</div>
      <div class="feat-desc">Hindi, Marathi, Tamil, Telugu, Bengali, Gujarati. Any lesson text translated in one click via MyMemory API — no key needed.</div>
      <span class="feat-badge" style="background:rgba(29,185,84,0.1);color:#1db954">6 languages</span>
    </div>
    <div class="feature-card" style="--feat-color:#8b5cf6">
      <div class="feat-icon">📷</div>
      <div class="feat-title">OCR Textbook Scanner</div>
      <div class="feat-desc">Take a photo of any textbook page. Tesseract.js extracts the text right in the browser — then simplify or translate it.</div>
      <span class="feat-badge" style="background:rgba(139,92,246,0.1);color:#8b5cf6">Tesseract.js</span>
    </div>
    <div class="feature-card" style="--feat-color:#ec4899">
      <div class="feat-icon">🖼️</div>
      <div class="feat-title">Image Descriptions</div>
      <div class="feat-desc">Every image gets an AI-generated text description read aloud to blind students via DeepAI's free captioning API.</div>
      <span class="feat-badge" style="background:rgba(236,72,153,0.1);color:#ec4899">DeepAI API</span>
    </div>
    <div class="feature-card" style="--feat-color:#f97316">
      <div class="feat-icon">🏆</div>
      <div class="feat-title">Gamification</div>
      <div class="feat-desc">Points, badges, daily streaks, subject progress bars. Students earn rewards for every lesson completed and quiz passed.</div>
      <span class="feat-badge" style="background:rgba(249,115,22,0.1);color:#f97316">Motivation engine</span>
    </div>
    <div class="feature-card" style="--feat-color:#14b8a6">
      <div class="feat-icon">⏱️</div>
      <div class="feat-title">Focus Timer (Pomodoro)</div>
      <div class="feat-desc">25-minute focus sessions with 5-minute breaks. ADHD mode activates this automatically with a clean, distraction-free view.</div>
      <span class="feat-badge" style="background:rgba(20,184,166,0.1);color:#14b8a6">ADHD support</span>
    </div>
    <div class="feature-card" style="--feat-color:#6366f1">
      <div class="feat-icon">📊</div>
      <div class="feat-title">Teacher Dashboard</div>
      <div class="feat-desc">Live charts showing student progress, time spent, struggling students alert. Teachers see everything at a glance.</div>
      <span class="feat-badge" style="background:rgba(99,102,241,0.1);color:#6366f1">Firebase + Chart.js</span>
    </div>
  </div>
</section>

<!-- LIVE DEMO SECTION -->
<section class="section" id="demo" aria-label="Live demo">
  <div class="section-label">Try it now</div>
  <h2 class="section-title">Live demo</h2>
  <p class="section-sub">Test every feature right here — no login needed.</p>

  <div class="demo-box">
    <div class="demo-tabs" role="tablist">
      <button class="demo-tab active" onclick="switchTab('simplify',this)" role="tab" aria-selected="true">✨ Simplify text</button>
      <button class="demo-tab" onclick="switchTab('translate',this)" role="tab" aria-selected="false">🌐 Translate</button>
      <button class="demo-tab" onclick="switchTab('voice',this)" role="tab" aria-selected="false">🎙️ Voice nav</button>
      <button class="demo-tab" onclick="switchTab('ocr',this)" role="tab" aria-selected="false">📷 OCR scanner</button>
      <button class="demo-tab" onclick="switchTab('timer',this)" role="tab" aria-selected="false">⏱️ Focus timer</button>
      <button class="demo-tab" onclick="switchTab('gamify',this)" role="tab" aria-selected="false">🏆 Gamification</button>
    </div>

    <!-- SIMPLIFY TAB -->
    <div class="demo-panel active" id="tab-simplify">
      <p style="color:var(--text2);font-size:0.88rem;margin-bottom:0.75rem">Paste any complex text and get a simplified version from our AI backend:</p>
      <textarea class="demo-textarea" id="simplify-input" placeholder="Paste any complex paragraph here... e.g. 'Photosynthesis is the process by which plants use sunlight, water, and carbon dioxide to produce oxygen and energy in the form of glucose...'" aria-label="Text to simplify"></textarea>
      <div class="demo-row">
        <button class="btn-primary" onclick="simplifyText()" style="padding:0.6rem 1.25rem;font-size:0.88rem">✨ Simplify with AI</button>
        <button class="btn-secondary" onclick="loadSampleText()" style="padding:0.6rem 1.25rem;font-size:0.88rem">Load sample</button>
        <button class="btn-secondary" onclick="speakResult('simplify-result')" style="padding:0.6rem 1.25rem;font-size:0.88rem">🔊 Read aloud</button>
      </div>
      <div class="demo-result" id="simplify-result" aria-live="polite"></div>
    </div>

    <!-- TRANSLATE TAB -->
    <div class="demo-panel" id="tab-translate">
      <p style="color:var(--text2);font-size:0.88rem;margin-bottom:0.75rem">Translate any English text to 6 Indian languages:</p>
      <textarea class="demo-textarea" id="translate-input" placeholder="Type English text here to translate..." aria-label="Text to translate">The sun rises in the east and sets in the west. Plants need sunlight to make food through a process called photosynthesis.</textarea>
      <div class="demo-row">
        <select class="lang-select" id="lang-select" aria-label="Select target language">
          <option value="hi">Hindi (हिंदी)</option>
          <option value="mr">Marathi (मराठी)</option>
          <option value="ta">Tamil (தமிழ்)</option>
          <option value="te">Telugu (తెలుగు)</option>
          <option value="bn">Bengali (বাংলা)</option>
          <option value="gu">Gujarati (ગુજરાતી)</option>
        </select>
        <button class="btn-primary" onclick="translateText()" style="padding:0.6rem 1.25rem;font-size:0.88rem">🌐 Translate</button>
        <button class="btn-secondary" onclick="speakResult('translate-result')" style="padding:0.6rem 1.25rem;font-size:0.88rem">🔊 Read aloud</button>
      </div>
      <div class="demo-result" id="translate-result" aria-live="polite"></div>
    </div>

    <!-- VOICE TAB -->
    <div class="demo-panel" id="tab-voice">
      <div class="voice-widget">
        <p style="color:var(--text2);font-size:0.88rem;text-align:center">Click the mic and speak a command. Try: "go to lesson", "read this page", "translate to Hindi", "next", "stop"</p>
        <button class="mic-btn" id="mic-btn" onclick="toggleVoice()" aria-label="Toggle voice recognition" aria-pressed="false">🎙️</button>
        <div class="voice-status" id="voice-status" aria-live="polite">Click mic to start listening</div>
        <div class="voice-transcript" id="voice-transcript" aria-live="polite">Your speech will appear here...</div>
        <div class="voice-commands" aria-label="Available voice commands">
          <div class="cmd-chip">"Next lesson"</div>
          <div class="cmd-chip">"Read this"</div>
          <div class="cmd-chip">"Translate to Hindi"</div>
          <div class="cmd-chip">"Go home"</div>
          <div class="cmd-chip">"Increase text"</div>
          <div class="cmd-chip">"Stop reading"</div>
          <div class="cmd-chip">"Open dashboard"</div>
          <div class="cmd-chip">"Start timer"</div>
        </div>
      </div>
    </div>

    <!-- OCR TAB -->
    <div class="demo-panel" id="tab-ocr">
      <p style="color:var(--text2);font-size:0.88rem;margin-bottom:1rem">Upload a photo of any textbook page. The app will extract all text from it:</p>
      <div class="upload-zone" onclick="document.getElementById('ocr-file').click()" onkeydown="if(event.key==='Enter')document.getElementById('ocr-file').click()" tabindex="0" role="button" aria-label="Upload image for text extraction">
        <div class="upload-zone-icon">📷</div>
        <div class="upload-zone-text">Click to upload a textbook photo<br/><small>Supports JPG, PNG, BMP</small></div>
      </div>
      <input type="file" id="ocr-file" accept="image/*" style="display:none" onchange="runOCR(this)" aria-label="Choose image file">
      <div class="demo-result" id="ocr-result" aria-live="polite"></div>
      <div class="demo-row" id="ocr-actions" style="display:none">
        <button class="btn-primary" onclick="document.getElementById('simplify-input').value=document.getElementById('ocr-raw').value;switchTab('simplify',document.querySelectorAll('.demo-tab')[0])" style="padding:0.6rem 1.25rem;font-size:0.88rem">✨ Simplify this text</button>
        <button class="btn-secondary" onclick="document.getElementById('translate-input').value=document.getElementById('ocr-raw').value;switchTab('translate',document.querySelectorAll('.demo-tab')[1])" style="padding:0.6rem 1.25rem;font-size:0.88rem">🌐 Translate this text</button>
      </div>
      <textarea id="ocr-raw" style="display:none"></textarea>
    </div>

    <!-- TIMER TAB -->
    <div class="demo-panel" id="tab-timer">
      <div class="timer-display">
        <div style="color:var(--text2);font-size:0.85rem;margin-bottom:0.5rem" id="timer-session-label">Focus Session 1 of 4</div>
        <div class="timer-clock" id="timer-clock" aria-live="polite" aria-label="Timer">25:00</div>
        <div class="timer-label" id="timer-label">Stay focused — you can do this! 💪</div>
        <div class="progress-bar-wrap" style="max-width:300px;margin:1rem auto 0">
          <div class="progress-bar" id="timer-progress"></div>
        </div>
        <div class="timer-btns">
          <button class="btn-primary" id="timer-start-btn" onclick="startTimer()" style="padding:0.65rem 1.5rem;font-size:0.9rem">▶ Start</button>
          <button class="btn-secondary" onclick="resetTimer()" style="padding:0.65rem 1.5rem;font-size:0.9rem">↺ Reset</button>
        </div>
        <div style="margin-top:1.5rem;display:flex;gap:1rem;justify-content:center;flex-wrap:wrap">
          <div style="text-align:center;padding:0.75rem 1.25rem;background:var(--bg3);border-radius:10px;border:1px solid var(--border)">
            <div style="font-size:1.4rem;font-weight:800;color:var(--green)" id="sessions-done">0</div>
            <div style="font-size:0.72rem;color:var(--text2);text-transform:uppercase;letter-spacing:0.06em">Sessions done</div>
          </div>
          <div style="text-align:center;padding:0.75rem 1.25rem;background:var(--bg3);border-radius:10px;border:1px solid var(--border)">
            <div style="font-size:1.4rem;font-weight:800;color:var(--gold)" id="focus-minutes">0</div>
            <div style="font-size:0.72rem;color:var(--text2);text-transform:uppercase;letter-spacing:0.06em">Focus minutes</div>
          </div>
        </div>
      </div>
    </div>

    <!-- GAMIFICATION TAB -->
    <div class="demo-panel" id="tab-gamify">
      <div class="points-display" style="margin-bottom:1.5rem">
        <div>
          <div class="points-num" id="user-points">0</div>
          <div style="font-size:0.75rem;color:var(--text2);text-transform:uppercase;letter-spacing:0.06em">Total points</div>
        </div>
        <div style="width:1px;background:var(--border);height:50px"></div>
        <div>
          <div class="streak-num" id="user-streak">0</div>
          <div style="font-size:0.75rem;color:var(--text2);text-transform:uppercase;letter-spacing:0.06em">Day streak 🔥</div>
        </div>
        <div style="flex:1;text-align:right">
          <div style="font-size:0.85rem;color:var(--text2)">Level</div>
          <div style="font-size:1.4rem;font-weight:800;color:var(--blue)" id="user-level">Beginner</div>
        </div>
      </div>
      <div style="font-size:0.85rem;font-weight:600;margin-bottom:0.75rem">Badges earned</div>
      <div class="badges-grid" id="badges-grid">
        <div class="badge-item" data-badge="first"><div class="badge-icon">⭐</div><div class="badge-label">First lesson</div></div>
        <div class="badge-item" data-badge="streak3"><div class="badge-icon">🔥</div><div class="badge-label">3-day streak</div></div>
        <div class="badge-item" data-badge="quiz"><div class="badge-icon">🎯</div><div class="badge-label">Quiz master</div></div>
        <div class="badge-item" data-badge="translate"><div class="badge-icon">🌐</div><div class="badge-label">Multilingual</div></div>
        <div class="badge-item" data-badge="voice"><div class="badge-icon">🎙️</div><div class="badge-label">Voice user</div></div>
        <div class="badge-item" data-badge="week"><div class="badge-icon">📅</div><div class="badge-label">7-day streak</div></div>
      </div>
      <div class="demo-row" style="margin-top:1.5rem">
        <button class="btn-primary" onclick="awardPoints(50,'lesson_complete')" style="padding:0.6rem 1.25rem;font-size:0.88rem">+50 pts Complete lesson</button>
        <button class="btn-secondary" onclick="awardPoints(100,'quiz_pass')" style="padding:0.6rem 1.25rem;font-size:0.88rem">+100 pts Pass quiz</button>
        <button class="btn-secondary" onclick="resetPoints()" style="padding:0.6rem 1.25rem;font-size:0.88rem">Reset</button>
      </div>
    </div>
  </div>
</section>

<!-- DASHBOARD PREVIEW -->
<section class="section" aria-label="Teacher dashboard preview">
  <div class="section-label">For teachers</div>
  <h2 class="section-title">Live analytics dashboard</h2>
  <p class="section-sub">Teachers see every student's progress, time spent, and get alerts for at-risk learners.</p>
  <div class="dashboard-preview">
    <div class="dash-header">
      <div class="dash-title">📊 Class Overview — Standard X, Section A</div>
      <div style="font-size:0.8rem;color:var(--text2)">Last updated: just now</div>
    </div>
    <div class="dash-body">
      <div class="dash-stats">
        <div class="dash-stat"><div class="dash-stat-num" style="color:var(--green)">24</div><div class="dash-stat-label">Active students</div></div>
        <div class="dash-stat"><div class="dash-stat-num" style="color:var(--blue)">187</div><div class="dash-stat-label">Lessons completed</div></div>
        <div class="dash-stat"><div class="dash-stat-num" style="color:var(--gold)">3</div><div class="dash-stat-label">Need attention ⚠</div></div>
        <div class="dash-stat"><div class="dash-stat-num" style="color:var(--coral)">4.2h</div><div class="dash-stat-label">Avg study time</div></div>
      </div>
      <table class="students-table" aria-label="Student progress table">
        <thead>
          <tr><th>Student</th><th>Profile</th><th>Progress</th><th>Points</th><th>Last active</th><th>Status</th></tr>
        </thead>
        <tbody>
          <tr><td>Aarav Singh</td><td>Dyslexic</td><td><div class="progress-mini"><div class="progress-mini-fill" style="width:78%"></div></div> 78%</td><td>⭐ 1240</td><td>Today</td><td><span class="status-dot green"></span>Active</td></tr>
          <tr><td>Priya Sharma</td><td>ADHD</td><td><div class="progress-mini"><div class="progress-mini-fill" style="width:65%"></div></div> 65%</td><td>⭐ 980</td><td>Today</td><td><span class="status-dot green"></span>Active</td></tr>
          <tr><td>Rohit Patel</td><td>Blind</td><td><div class="progress-mini"><div class="progress-mini-fill" style="width:91%"></div></div> 91%</td><td>⭐ 1750</td><td>Yesterday</td><td><span class="status-dot yellow"></span>Good</td></tr>
          <tr class="alert-row"><td>Sneha Nair</td><td>Motor</td><td><div class="progress-mini"><div class="progress-mini-fill" style="width:22%"></div></div> 22%</td><td>⭐ 120</td><td>5 days ago</td><td><span class="status-dot red"></span><span class="alert-badge">Needs help</span></td></tr>
          <tr><td>Karan Mehta</td><td>Standard</td><td><div class="progress-mini"><div class="progress-mini-fill" style="width:55%"></div></div> 55%</td><td>⭐ 640</td><td>Today</td><td><span class="status-dot green"></span>Active</td></tr>
        </tbody>
      </table>
      <div style="margin-top:1rem;text-align:center">
        <a href="dashboard.html" class="btn-primary" style="display:inline-flex;padding:0.65rem 1.5rem;font-size:0.88rem">View full dashboard →</a>
      </div>
    </div>
  </div>
</section>

<!-- FOOTER -->
<footer class="footer">
  <div class="footer-logo">🧠 Brainies</div>
  <p>Building inclusive education, one interface at a time.</p>
  <p style="margin-top:0.5rem">Team Brainies · Datathon 2026 · All tools free & open source</p>
</footer>

<!-- ACCESSIBILITY TOOLBAR -->
<div class="a11y-toolbar" aria-label="Accessibility tools">
  <div class="a11y-label">Accessibility</div>
  <button class="a11y-btn" onclick="changeFontSize(1)" title="Increase text size" aria-label="Increase text size">A+</button>
  <button class="a11y-btn" onclick="changeFontSize(-1)" title="Decrease text size" aria-label="Decrease text size">A-</button>
  <button class="a11y-btn" id="contrast-btn" onclick="toggleContrast()" title="Toggle high contrast" aria-label="Toggle high contrast">◑</button>
  <button class="a11y-btn" onclick="toggleTTS()" title="Text to speech" aria-label="Toggle text to speech">🔊</button>
</div>

<!-- TESSERACT -->
<script src="https://cdn.jsdelivr.net/npm/tesseract.js@4/dist/tesseract.min.js"></script>

<script>
// ── CONFIG ── Change this to your deployed Python backend URL
const API_BASE = 'http://localhost:5000';

// ── PROFILE SWITCHER ──
const MODES = ['blind','dyslexic','adhd','deaf','motor','default'];
function setProfile(mode, card) {
  MODES.forEach(m => document.body.classList.remove('mode-'+m));
  if(mode !== 'default') document.body.classList.add('mode-'+mode);
  document.querySelectorAll('.profile-card').forEach(c => { c.classList.remove('active'); c.setAttribute('aria-checked','false'); });
  card.classList.add('active');
  card.setAttribute('aria-checked','true');
  localStorage.setItem('brainies_profile', mode);
  announceToScreenReader('Profile switched to ' + mode + ' mode');
  if(mode === 'blind') speak('Blind mode activated. Screen reader and high contrast enabled.');
  if(mode === 'dyslexic') speak('Dyslexic mode activated. OpenDyslexic font and simplified layout enabled.');
  if(mode === 'adhd') speak('Focus mode activated. Distractions removed.');
}

// Load saved profile on page load
// ── BLIND ONBOARDING SYSTEM ──
// All the voice/keyboard profile-selection logic for blind users

let ob_index = 0;
const OB_PROFILES = ['blind','dyslexic','adhd','deaf','motor','default'];

function srAnnounce(msg) {
  const el = document.getElementById('sr-announce');
  if(el) { el.textContent = ''; requestAnimationFrame(() => { el.textContent = msg; }); }
}

function obSpeak(text, onDone) {
  if(!('speechSynthesis' in window)) { if(onDone) onDone(); return; }
  window.speechSynthesis.cancel();
  const u = new SpeechSynthesisUtterance(text);
  u.lang = 'en-IN'; u.rate = 0.88; u.volume = 1;
  if(onDone) u.onend = onDone;
  window.speechSynthesis.speak(u);
}

function setOBStatus(msg) {
  const el = document.getElementById('onboarding-status');
  if(el) el.textContent = msg;
  srAnnounce(msg);
}

function highlightOBOption(idx) {
  document.querySelectorAll('.ob-opt').forEach((b,i) => b.classList.toggle('ob-focused', i===idx));
  document.querySelectorAll('.ob-opt')[idx]?.focus();
}

function startBlindOnboarding() {
  const overlay = document.getElementById('blind-onboarding');
  if(!overlay) return;
  overlay.style.display = 'flex';
  overlay.focus();

  // Attach keyboard handler
  document.addEventListener('keydown', obKeyHandler);

  // Attach click handlers on all option buttons
  document.querySelectorAll('.ob-opt').forEach((btn, i) => {
    btn.addEventListener('click', () => {
      const prof = btn.dataset.profile;
      confirmOBProfile(prof);
    });
  });

  // Speak welcome message, then start listening
  const welcomeMsg =
    'Welcome to Brainies. This app adapts to your needs. ' +
    'I will now ask you to say your condition. ' +
    'You can say: blind, dyslexic, A D H D, deaf, motor, or standard. ' +
    'Or press Tab to cycle options and Enter to select.';

  setOBStatus('Preparing welcome message…');
  obSpeak(welcomeMsg, () => {
    setOBStatus('Please say your condition — blind, dyslexic, ADHD, deaf, motor, or standard.');
    showMicPulse(true);
    startOBListening();
  });
}

function showMicPulse(on) {
  const el = document.getElementById('mic-pulse');
  if(el) el.style.display = on ? 'flex' : 'none';
}

let obRecognition = null;
let obListening = false;

function startOBListening() {
  const SR = window.SpeechRecognition || window.webkitSpeechRecognition;
  if(!SR) {
    setOBStatus('Voice not supported — use Tab key to cycle, Enter to select.');
    showMicPulse(false);
    return;
  }
  if(obListening) return;

  obRecognition = new SR();
  obRecognition.lang = 'en-IN';
  obRecognition.interimResults = false;
  obRecognition.maxAlternatives = 5;
  obListening = true;

  obRecognition.onresult = (e) => {
    obListening = false;
    showMicPulse(false);
    const alts = Array.from(e.results[0]).map(r => r.transcript.toLowerCase().trim());
    console.log('Heard alternatives:', alts);
    const spoken = alts.join(' ');
    matchOBSpeech(spoken);
  };

  obRecognition.onerror = (err) => {
    obListening = false;
    showMicPulse(false);
    if(err.error === 'not-allowed') {
      setOBStatus('Microphone not allowed. Use Tab key to cycle options, Enter to select.');
    } else {
      setOBStatus("Didn't catch that. Try again or use Tab + Enter.");
      obSpeak("Sorry, I didn't catch that. Please try saying your condition again, or press Tab to cycle through options.", () => {
        showMicPulse(true);
        startOBListening();
      });
    }
  };

  obRecognition.onend = () => { obListening = false; };
  obRecognition.start();
}

const OB_MAP = {
  blind:    ['blind','visually impaired','vision','cannot see','low vision','no vision'],
  dyslexic: ['dyslexic','dyslexia','reading','reading difficulty','reading problem'],
  adhd:     ['adhd','a d h d','attention','hyperactive','focus problem','add'],
  deaf:     ['deaf','hearing','hard of hearing','cannot hear','hearing impaired'],
  motor:    ['motor','motor impaired','physical','hand','movement','cannot use hands','cerebral'],
  default:  ['standard','normal','none','no condition','nothing','skip'],
};

function matchOBSpeech(spoken) {
  for(const [profile, phrases] of Object.entries(OB_MAP)) {
    if(phrases.some(p => spoken.includes(p))) {
      confirmOBProfile(profile);
      return;
    }
  }
  // No match
  obSpeak(
    'I heard: ' + spoken + '. I didn\'t recognise that condition. Please say blind, dyslexic, ADHD, deaf, motor, or standard.',
    () => { showMicPulse(true); startOBListening(); }
  );
  setOBStatus('Not recognised. Try again or press Tab + Enter.');
}

function confirmOBProfile(profile) {
  showMicPulse(false);
  if(obRecognition) { try { obRecognition.stop(); } catch(e){} }
  document.removeEventListener('keydown', obKeyHandler);

  const labels = {
    blind:'Blind mode', dyslexic:'Dyslexic mode',
    adhd:'ADHD focus mode', deaf:'Deaf mode',
    motor:'Motor impaired mode', default:'Standard mode'
  };
  const confirmMsg = labels[profile] + ' selected and activated. Starting Brainies now.';
  setOBStatus(confirmMsg);
  obSpeak(confirmMsg, () => {
    // Dismiss overlay and apply profile
    dismissOnboarding();
    const card = document.querySelector('[data-mode="' + profile + '"]');
    if(card) setProfile(profile, card);
    // Save to backend
    saveProfileToBackend(profile);
  });
}

function obKeyHandler(e) {
  if(e.key === 'Tab') {
    e.preventDefault();
    ob_index = (ob_index + 1) % OB_PROFILES.length;
    highlightOBOption(ob_index);
    const name = OB_PROFILES[ob_index];
    obSpeak('Option ' + (ob_index+1) + ' of ' + OB_PROFILES.length + ': ' + name + '. Press Enter to select.');
    setOBStatus('Focused: ' + name + ' — press Enter to select.');
  }
  if(e.key === 'Enter' || e.key === ' ') {
    e.preventDefault();
    confirmOBProfile(OB_PROFILES[ob_index]);
  }
  if(e.key === 'Escape') {
    dismissOnboarding();
  }
}

function dismissOnboarding() {
  const overlay = document.getElementById('blind-onboarding');
  if(overlay) overlay.style.display = 'none';
  document.removeEventListener('keydown', obKeyHandler);
  window.speechSynthesis && window.speechSynthesis.cancel();
  showMicPulse(false);
}

async function saveProfileToBackend(profile) {
  const studentId = localStorage.getItem('brainies_student_id') || 'student_' + Math.random().toString(36).substr(2,8);
  localStorage.setItem('brainies_student_id', studentId);
  try {
    await fetch(API_BASE + '/save-profile', {
      method: 'POST',
      headers: {'Content-Type':'application/json'},
      body: JSON.stringify({ student_id: studentId, profile: profile })
    });
  } catch(e) { console.log('Backend not running — profile saved locally only'); }
}

// ── PAGE LOAD — check for saved profile, else run onboarding ──
window.addEventListener('load', () => {
  const saved = localStorage.getItem('brainies_profile');
  loadGamificationData();
  loadTimer();

  if(saved && saved !== 'null') {
    // Returning user — restore profile silently + speak short welcome
    const card = document.querySelector('[data-mode="' + saved + '"]');
    if(card) setProfile(saved, card);
    if(saved === 'blind') {
      setTimeout(() => obSpeak('Welcome back to Brainies. Blind mode is active. Press Alt V for voice navigation, Alt T for text to speech.'), 600);
    }
  } else {
    // First visit — show onboarding after short delay
    setTimeout(() => startBlindOnboarding(), 600);
  }
});

// ── TEXT TO SPEECH ──
let ttsActive = false;
let currentUtterance = null;
function speak(text) {
  if('speechSynthesis' in window) {
    window.speechSynthesis.cancel();
    currentUtterance = new SpeechSynthesisUtterance(text);
    currentUtterance.lang = 'en-IN';
    currentUtterance.rate = 0.9;
    window.speechSynthesis.speak(currentUtterance);
  }
}
function toggleTTS() {
  ttsActive = !ttsActive;
  const btn = document.getElementById('tts-toggle');
  if(ttsActive) {
    btn.classList.add('speaking');
    btn.textContent = '🔊 Speaking...';
    speak(document.body.innerText.substring(0,500));
  } else {
    btn.classList.remove('speaking');
    btn.textContent = '🔊 Read aloud';
    window.speechSynthesis && window.speechSynthesis.cancel();
  }
}
function speakResult(id) {
  const el = document.getElementById(id);
  if(el && el.textContent.trim()) speak(el.textContent);
}
function announceToScreenReader(msg) {
  let live = document.getElementById('sr-live');
  if(!live) { live = document.createElement('div'); live.id='sr-live'; live.setAttribute('aria-live','assertive'); live.style.cssText='position:absolute;left:-9999px'; document.body.appendChild(live); }
  live.textContent = msg;
}

// ── DEMO TABS ──
function switchTab(name, btn) {
  document.querySelectorAll('.demo-panel').forEach(p => p.classList.remove('active'));
  document.querySelectorAll('.demo-tab').forEach(b => { b.classList.remove('active'); b.setAttribute('aria-selected','false'); });
  document.getElementById('tab-'+name).classList.add('active');
  btn.classList.add('active');
  btn.setAttribute('aria-selected','true');
}

// ── AI SIMPLIFY ──
async function simplifyText() {
  const text = document.getElementById('simplify-input').value.trim();
  if(!text) return alert('Please enter some text first!');
  const result = document.getElementById('simplify-result');
  result.className = 'demo-result show loading';
  result.textContent = '✨ Simplifying with AI... (calling Python backend)';
  try {
    const r = await fetch(`${API_BASE}/simplify`, {
      method:'POST', headers:{'Content-Type':'application/json'},
      body: JSON.stringify({text})
    });
    const data = await r.json();
    result.className = 'demo-result show';
    result.innerHTML = `<strong>Simplified:</strong><br/>${data.result || data.simplified}`;
    awardPoints(10, 'used_simplify');
  } catch(e) {
    // Fallback demo if backend not running
    result.className = 'demo-result show';
    result.innerHTML = `<strong>Simplified (demo mode — start Python backend for AI):</strong><br/>Plants make food using sunlight, water, and air. They breathe in carbon dioxide and breathe out oxygen. This process is called photosynthesis.`;
  }
}

function loadSampleText() {
  document.getElementById('simplify-input').value = "Photosynthesis is the process by which plants use sunlight, water, and carbon dioxide to produce oxygen and energy in the form of glucose. This process takes place in the chloroplasts, specifically using the green pigment chlorophyll. The light-dependent reactions occur in the thylakoid membranes while the Calvin cycle occurs in the stroma.";
}

// ── TRANSLATE ──
async function translateText() {
  const text = document.getElementById('translate-input').value.trim();
  const lang = document.getElementById('lang-select').value;
  if(!text) return alert('Please enter some text first!');
  const result = document.getElementById('translate-result');
  result.className = 'demo-result show loading';
  result.textContent = '🌐 Translating...';
  try {
    // Try Python backend first, then fallback to direct API
    let translated;
    try {
      const r = await fetch(`${API_BASE}/translate`, {
        method:'POST', headers:{'Content-Type':'application/json'},
        body: JSON.stringify({text, lang})
      });
      const data = await r.json();
      translated = data.result || data.translated;
    } catch {
      // Direct call to MyMemory (fallback)
      const r = await fetch(`https://api.mymemory.translated.net/get?q=${encodeURIComponent(text)}&langpair=en|${lang}`);
      const data = await r.json();
      translated = data.responseData.translatedText;
    }
    result.className = 'demo-result show';
    result.innerHTML = `<strong>Translated:</strong><br/>${translated}`;
    awardPoints(10, 'used_translate');
  } catch(e) {
    result.className = 'demo-result show';
    result.textContent = 'Translation failed. Please check your internet connection.';
  }
}

// ── VOICE NAVIGATION ──
let recognizing = false;
let recognition;
function initSpeechRecognition() {
  if(!('webkitSpeechRecognition' in window || 'SpeechRecognition' in window)) {
    document.getElementById('voice-status').textContent = '❌ Voice not supported in this browser. Use Chrome.';
    return false;
  }
  const SR = window.SpeechRecognition || window.webkitSpeechRecognition;
  recognition = new SR();
  recognition.lang = 'en-IN';
  recognition.continuous = true;
  recognition.interimResults = true;
  recognition.onstart = () => { document.getElementById('voice-status').textContent = '🔴 Listening...'; };
  recognition.onresult = (e) => {
    const transcript = Array.from(e.results).map(r=>r[0].transcript).join('').toLowerCase();
    document.getElementById('voice-transcript').textContent = transcript;
    handleVoiceCommand(transcript);
  };
  recognition.onerror = (e) => { document.getElementById('voice-status').textContent = 'Error: ' + e.error; };
  recognition.onend = () => {
    recognizing = false;
    document.getElementById('mic-btn').classList.remove('listening');
    document.getElementById('mic-btn').setAttribute('aria-pressed','false');
    document.getElementById('voice-status').textContent = 'Click mic to start listening';
  };
  return true;
}
function toggleVoice() {
  if(!recognition && !initSpeechRecognition()) return;
  const btn = document.getElementById('mic-btn');
  if(recognizing) {
    recognition.stop(); recognizing = false;
    btn.classList.remove('listening'); btn.setAttribute('aria-pressed','false');
  } else {
    recognition.start(); recognizing = true;
    btn.classList.add('listening'); btn.setAttribute('aria-pressed','true');
    awardPoints(5,'used_voice');
  }
}
function handleVoiceCommand(text) {
  if(text.includes('next') || text.includes('lesson')) { speak('Going to lessons'); setTimeout(()=>window.location='lesson.html',800); }
  else if(text.includes('dashboard') || text.includes('teacher')) { speak('Opening dashboard'); setTimeout(()=>window.location='dashboard.html',800); }
  else if(text.includes('home') || text.includes('go back')) { speak('Going home'); window.scrollTo({top:0,behavior:'smooth'}); }
  else if(text.includes('read') || text.includes('read this')) { speak(document.body.innerText.substring(0,600)); }
  else if(text.includes('hindi')) { document.getElementById('lang-select').value='hi'; speak('Language set to Hindi'); }
  else if(text.includes('stop') || text.includes('quiet')) { window.speechSynthesis.cancel(); speak('Stopped'); }
  else if(text.includes('increase') || text.includes('bigger')) { changeFontSize(1); speak('Text size increased'); }
  else if(text.includes('timer') || text.includes('start timer')) { switchTab('timer',document.querySelectorAll('.demo-tab')[4]); startTimer(); }
}

// ── OCR ──
async function runOCR(input) {
  const file = input.files[0];
  if(!file) return;
  const result = document.getElementById('ocr-result');
  result.className = 'demo-result show loading';
  result.textContent = '📷 Scanning image for text... This may take 10-20 seconds.';
  try {
    const { data: { text } } = await Tesseract.recognize(file, 'eng', {
      logger: m => { if(m.status==='recognizing text') result.textContent = `📷 Scanning... ${Math.round(m.progress*100)}%`; }
    });
    result.className = 'demo-result show';
    result.innerHTML = `<strong>Text extracted from image:</strong><br/><br/>${text.trim() || '(No text detected — try a clearer image)'}`;
    document.getElementById('ocr-raw').value = text.trim();
    document.getElementById('ocr-actions').style.display = 'flex';
    awardPoints(20,'used_ocr');
  } catch(e) {
    result.className = 'demo-result show';
    result.textContent = 'OCR failed. Please try with a clearer image.';
  }
}

// ── FOCUS TIMER ──
let timerInterval, timerSeconds = 25*60, timerRunning = false;
let isBreak = false, sessionCount = 0;
function updateTimerDisplay() {
  const m = String(Math.floor(timerSeconds/60)).padStart(2,'0');
  const s = String(timerSeconds%60).padStart(2,'0');
  document.getElementById('timer-clock').textContent = `${m}:${s}`;
  const total = isBreak ? 5*60 : 25*60;
  const pct = ((total-timerSeconds)/total)*100;
  document.getElementById('timer-progress').style.width = pct+'%';
}
function startTimer() {
  if(timerRunning) {
    clearInterval(timerInterval); timerRunning=false;
    document.getElementById('timer-start-btn').textContent='▶ Resume';
    return;
  }
  timerRunning=true;
  document.getElementById('timer-start-btn').textContent='⏸ Pause';
  timerInterval = setInterval(()=>{
    timerSeconds--;
    updateTimerDisplay();
    if(timerSeconds<=0) {
      clearInterval(timerInterval); timerRunning=false;
      if(!isBreak) {
        sessionCount++;
        document.getElementById('sessions-done').textContent=sessionCount;
        document.getElementById('focus-minutes').textContent=sessionCount*25;
        document.getElementById('timer-session-label').textContent=`Break time! Session ${sessionCount} complete ✅`;
        document.getElementById('timer-label').textContent='Great work! Take a 5-minute break.';
        document.getElementById('timer-clock').style.color='var(--gold)';
        isBreak=true; timerSeconds=5*60;
        speak('Focus session complete! Take a 5 minute break.');
        awardPoints(30,'focus_session');
      } else {
        document.getElementById('timer-session-label').textContent=`Focus Session ${sessionCount+1} of 4`;
        document.getElementById('timer-label').textContent='Break over! Ready for the next session?';
        document.getElementById('timer-clock').style.color='var(--green)';
        isBreak=false; timerSeconds=25*60;
        speak('Break over. Ready to focus again?');
      }
      document.getElementById('timer-start-btn').textContent='▶ Start';
      updateTimerDisplay();
    }
  },1000);
}
function resetTimer() {
  clearInterval(timerInterval); timerRunning=false; isBreak=false; timerSeconds=25*60;
  document.getElementById('timer-start-btn').textContent='▶ Start';
  document.getElementById('timer-clock').style.color='var(--green)';
  document.getElementById('timer-label').textContent='Stay focused — you can do this! 💪';
  updateTimerDisplay();
}
function loadTimer() { updateTimerDisplay(); }

// ── GAMIFICATION ──
let userPoints=0, userStreak=0, earnedBadges=[];
const LEVELS=[{pts:0,name:'Beginner'},{pts:200,name:'Explorer'},{pts:500,name:'Scholar'},{pts:1000,name:'Expert'},{pts:2000,name:'Master'}];
function loadGamificationData() {
  userPoints = parseInt(localStorage.getItem('brainies_points')||'0');
  userStreak = parseInt(localStorage.getItem('brainies_streak')||'0');
  earnedBadges = JSON.parse(localStorage.getItem('brainies_badges')||'[]');
  updateGamificationUI();
}
function awardPoints(pts, activity) {
  userPoints += pts;
  localStorage.setItem('brainies_points',userPoints);
  checkBadges(activity);
  updateGamificationUI();
  // Small floating toast
  showToast(`+${pts} points!`);
}
function checkBadges(activity) {
  const toEarn=[];
  if(userPoints>=50 && !earnedBadges.includes('first')) toEarn.push('first');
  if(userStreak>=3 && !earnedBadges.includes('streak3')) toEarn.push('streak3');
  if(activity==='quiz_pass' && !earnedBadges.includes('quiz')) toEarn.push('quiz');
  if(activity==='used_translate' && !earnedBadges.includes('translate')) toEarn.push('translate');
  if(activity==='used_voice' && !earnedBadges.includes('voice')) toEarn.push('voice');
  if(userStreak>=7 && !earnedBadges.includes('week')) toEarn.push('week');
  toEarn.forEach(b=>{earnedBadges.push(b);showToast('🏆 Badge unlocked: '+b+'!');});
  localStorage.setItem('brainies_badges',JSON.stringify(earnedBadges));
}
function updateGamificationUI() {
  document.getElementById('user-points').textContent=userPoints;
  document.getElementById('user-streak').textContent=userStreak;
  const level = [...LEVELS].reverse().find(l=>userPoints>=l.pts);
  document.getElementById('user-level').textContent=level.name;
  document.querySelectorAll('.badge-item').forEach(b=>{
    const badge=b.dataset.badge;
    b.classList.toggle('earned',earnedBadges.includes(badge));
  });
}
function resetPoints() {
  userPoints=0;userStreak=0;earnedBadges=[];
  localStorage.removeItem('brainies_points');localStorage.removeItem('brainies_streak');localStorage.removeItem('brainies_badges');
  updateGamificationUI();
}

// ── TOAST NOTIFICATION ──
function showToast(msg) {
  let t = document.createElement('div');
  t.textContent = msg;
  t.style.cssText='position:fixed;bottom:5rem;left:50%;transform:translateX(-50%);background:var(--green);color:#fff;padding:0.6rem 1.25rem;border-radius:50px;font-size:0.85rem;font-weight:600;z-index:9999;animation:fadeUp 0.3s ease';
  document.body.appendChild(t);
  setTimeout(()=>t.remove(),2500);
}

// ── FONT SIZE ──
let currentFontSize = 16;
function changeFontSize(dir) {
  currentFontSize = Math.max(12,Math.min(24,currentFontSize+dir*2));
  document.documentElement.style.setProperty('--font-size',currentFontSize+'px');
}

// ── HIGH CONTRAST ──
function toggleContrast() {
  document.body.classList.toggle('mode-contrast');
  document.getElementById('contrast-btn').classList.toggle('active');
}

// ── KEYBOARD NAV ──
document.addEventListener('keydown', e => {
  if(e.altKey && e.key==='v') toggleVoice();
  if(e.altKey && e.key==='t') toggleTTS();
  if(e.altKey && e.key==='+') changeFontSize(1);
  if(e.altKey && e.key==='-') changeFontSize(-1);
});
</script>
</body>
</html>
