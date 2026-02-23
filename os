<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>UR-ImpactOS | University of Rwanda</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:ital,wght@0,300;0,400;0,500;1,300&display=swap" rel="stylesheet">
<style>
  :root {
    --bg:#07090f; --surface:#0e1118; --surface2:#141924; --border:#1e2535;
    --accent:#00d4a1; --accent2:#4f8ef7; --accent3:#f7c948; --accent4:#f76f4f;
    --text:#e8edf5; --muted:#6b7a99;
  }
  *{margin:0;padding:0;box-sizing:border-box;}
  body{font-family:'DM Sans',sans-serif;background:var(--bg);color:var(--text);min-height:100vh;}

  /* AUTH */
  .auth-screen{min-height:100vh;display:flex;align-items:center;justify-content:center;
    background:radial-gradient(ellipse at 60% 20%,rgba(0,212,161,.07) 0%,transparent 60%),
               radial-gradient(ellipse at 20% 80%,rgba(79,142,247,.06) 0%,transparent 60%),var(--bg);
    padding:20px;}
  .auth-box{width:440px;max-width:100%;background:var(--surface);border:1px solid var(--border);border-radius:20px;overflow:hidden;animation:fadeUp .5s ease;}
  .auth-top{padding:36px 36px 28px;border-bottom:1px solid var(--border);text-align:center;}
  .auth-logo{width:52px;height:52px;background:linear-gradient(135deg,var(--accent),var(--accent2));border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:24px;margin:0 auto 14px;}
  .auth-title{font-family:'Syne',sans-serif;font-weight:800;font-size:22px;color:var(--text);margin-bottom:4px;}
  .auth-sub{font-size:13px;color:var(--muted);}
  .auth-tabs{display:flex;border-bottom:1px solid var(--border);}
  .auth-tab{flex:1;padding:14px;text-align:center;font-size:13px;font-weight:600;color:var(--muted);cursor:pointer;border-bottom:2px solid transparent;transition:all .2s;}
  .auth-tab.active{color:var(--accent);border-bottom-color:var(--accent);}
  .auth-body{padding:28px 36px 32px;}
  .auth-panel{display:none;}
  .auth-panel.active{display:block;}
  .form-group{margin-bottom:16px;}
  .form-label{display:block;font-size:11px;font-weight:600;letter-spacing:.8px;text-transform:uppercase;color:var(--muted);margin-bottom:7px;}
  input,select{width:100%;background:var(--surface2);border:1px solid var(--border);color:var(--text);border-radius:9px;padding:11px 14px;font-family:'DM Sans',sans-serif;font-size:13.5px;outline:none;transition:border-color .2s;}
  input:focus,select:focus{border-color:var(--accent);}
  select option{background:var(--surface2);}
  .btn-full{width:100%;background:var(--accent);border:none;color:#07090f;font-weight:700;font-size:14px;padding:13px;border-radius:9px;cursor:pointer;font-family:'DM Sans',sans-serif;margin-top:4px;transition:all .2s;letter-spacing:.2px;}
  .btn-full:hover{background:#00f0b8;transform:translateY(-1px);}
  .auth-msg{font-size:12px;color:var(--muted);text-align:center;margin-top:16px;}
  .auth-error{background:rgba(247,111,79,.1);border:1px solid rgba(247,111,79,.25);color:var(--accent4);padding:10px 14px;border-radius:8px;font-size:12.5px;margin-bottom:14px;display:none;}
  .auth-success{background:rgba(0,212,161,.1);border:1px solid rgba(0,212,161,.25);color:var(--accent);padding:10px 14px;border-radius:8px;font-size:12.5px;margin-bottom:14px;display:none;}
  .role-info{font-size:11px;color:var(--muted);background:var(--surface2);border:1px solid var(--border);border-radius:8px;padding:10px 14px;margin-bottom:14px;line-height:1.6;}
  .form-row{display:grid;grid-template-columns:1fr 1fr;gap:12px;}

  /* APP */
  .app-shell{display:none;}
  .app-shell.visible{display:flex;min-height:100vh;}
  .sidebar{width:250px;background:var(--surface);border-right:1px solid var(--border);display:flex;flex-direction:column;position:fixed;height:100vh;z-index:100;}
  .logo-area{padding:22px 18px 16px;border-bottom:1px solid var(--border);}
  .logo-badge{display:flex;align-items:center;gap:10px;}
  .logo-icon{width:34px;height:34px;background:linear-gradient(135deg,var(--accent),var(--accent2));border-radius:8px;display:flex;align-items:center;justify-content:center;font-size:16px;}
  .logo-text{font-family:'Syne',sans-serif;font-weight:800;font-size:16px;color:var(--text);}
  .logo-sub{font-size:10px;color:var(--muted);margin-top:3px;}
  nav{flex:1;padding:14px 10px;overflow-y:auto;}
  .nav-item{display:flex;align-items:center;gap:11px;padding:10px 12px;border-radius:8px;cursor:pointer;color:var(--muted);font-size:13.5px;font-weight:500;transition:all .2s;margin-bottom:2px;}
  .nav-item:hover{background:var(--surface2);color:var(--text);}
  .nav-item.active{background:rgba(0,212,161,.1);color:var(--accent);border:1px solid rgba(0,212,161,.2);}
  .nav-icon{font-size:15px;width:18px;text-align:center;}
  .nav-badge{margin-left:auto;background:var(--accent4);color:#fff;font-size:10px;font-weight:700;padding:2px 6px;border-radius:10px;}
  .sidebar-footer{padding:14px;border-top:1px solid var(--border);}
  .user-card{display:flex;align-items:center;gap:10px;padding:10px;background:var(--surface2);border-radius:10px;border:1px solid transparent;transition:border-color .2s;}
  .user-card:hover{border-color:var(--border);}
  .user-avatar{width:34px;height:34px;background:linear-gradient(135deg,var(--accent2),var(--accent));border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:700;color:#fff;font-family:'Syne',sans-serif;flex-shrink:0;}
  .uname{font-size:13px;font-weight:600;color:var(--text);}
  .urole{font-size:11px;color:var(--muted);}
  .logout-btn{margin-left:auto;background:none;border:none;color:var(--muted);font-size:16px;cursor:pointer;padding:4px;transition:color .2s;}
  .logout-btn:hover{color:var(--accent4);}
  .main{margin-left:250px;flex:1;display:flex;flex-direction:column;}
  .topbar{background:var(--surface);border-bottom:1px solid var(--border);padding:0 26px;height:60px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:50;}
  .page-title{font-family:'Syne',sans-serif;font-weight:700;font-size:18px;}
  .topbar-right{display:flex;align-items:center;gap:12px;}
  .notif-dot{width:8px;height:8px;background:var(--accent4);border-radius:50%;display:inline-block;animation:pulse 2s infinite;}
  .content{padding:26px;flex:1;}
  .section{display:none;}
  .section.active{display:block;animation:fadeUp .35s ease;}

  /* COMPONENTS */
  .stats-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-bottom:22px;}
  .stat-card{background:var(--surface);border:1px solid var(--border);border-radius:14px;padding:20px;position:relative;overflow:hidden;transition:border-color .2s,transform .2s;}
  .stat-card:hover{border-color:var(--accent);transform:translateY(-2px);}
  .stat-label{font-size:11.5px;color:var(--muted);font-weight:500;margin-bottom:10px;}
  .stat-value{font-family:'Syne',sans-serif;font-size:30px;font-weight:800;color:var(--text);line-height:1;margin-bottom:7px;}
  .stat-delta{font-size:12px;}
  .delta-up{color:var(--accent);}
  .delta-down{color:var(--accent4);}
  .stat-icon{position:absolute;top:16px;right:16px;font-size:20px;opacity:.25;}
  .card{background:var(--surface);border:1px solid var(--border);border-radius:14px;overflow:hidden;margin-bottom:20px;}
  .card-header{padding:15px 20px;border-bottom:1px solid var(--border);display:flex;align-items:center;justify-content:space-between;}
  .card-title{font-family:'Syne',sans-serif;font-weight:700;font-size:14px;}
  .card-body{padding:20px;}
  .grid-6-4{display:grid;grid-template-columns:3fr 2fr;gap:18px;}
  table{width:100%;border-collapse:collapse;}
  th{text-align:left;font-size:10.5px;font-weight:600;letter-spacing:1px;text-transform:uppercase;color:var(--muted);padding:10px 16px;background:var(--surface2);}
  td{padding:12px 16px;font-size:13px;border-bottom:1px solid var(--border);color:var(--text);}
  tr:last-child td{border-bottom:none;}
  tr:hover td{background:rgba(255,255,255,.02);}
  .badge{display:inline-flex;align-items:center;padding:3px 9px;border-radius:20px;font-size:11px;font-weight:600;}
  .badge-green{background:rgba(0,212,161,.12);color:var(--accent);}
  .badge-blue{background:rgba(79,142,247,.12);color:var(--accent2);}
  .badge-yellow{background:rgba(247,201,72,.12);color:var(--accent3);}
  .badge-red{background:rgba(247,111,79,.12);color:var(--accent4);}
  .badge-grey{background:rgba(107,122,153,.12);color:var(--muted);}
  .progress-wrap{background:var(--surface2);border-radius:99px;height:5px;overflow:hidden;}
  .progress-bar{height:100%;border-radius:99px;}
  .bar-green{background:linear-gradient(90deg,var(--accent),#00f0b8);}
  .bar-blue{background:linear-gradient(90deg,var(--accent2),#87b5ff);}
  .bar-yellow{background:linear-gradient(90deg,var(--accent3),#ffd97a);}
  .bar-red{background:linear-gradient(90deg,var(--accent4),#ff9b80);}
  .alert{padding:11px 15px;border-radius:9px;font-size:12.5px;margin-bottom:10px;display:flex;align-items:flex-start;gap:9px;}
  .alert-warn{background:rgba(247,201,72,.07);border:1px solid rgba(247,201,72,.2);color:var(--accent3);}
  .alert-err{background:rgba(247,111,79,.07);border:1px solid rgba(247,111,79,.2);color:var(--accent4);}
  .alert-ok{background:rgba(0,212,161,.07);border:1px solid rgba(0,212,161,.2);color:var(--accent);}
  .college-row{display:flex;align-items:center;padding:11px 0;border-bottom:1px solid var(--border);gap:14px;}
  .college-row:last-child{border-bottom:none;}
  .college-name{width:170px;font-size:12.5px;font-weight:600;flex-shrink:0;}
  .college-bar-wrap{flex:1;}
  .college-val{width:40px;text-align:right;font-family:'Syne',sans-serif;font-weight:700;font-size:13px;}
  .kpi-ring{display:flex;align-items:center;gap:16px;padding:14px 0;border-bottom:1px solid var(--border);}
  .kpi-ring:last-child{border-bottom:none;padding-bottom:0;}
  .ring-visual{width:48px;height:48px;border-radius:50%;display:flex;align-items:center;justify-content:center;flex-shrink:0;font-family:'Syne',sans-serif;font-weight:800;font-size:11px;}
  .kpi-info{flex:1;}
  .kpi-name{font-size:13px;font-weight:600;color:var(--text);margin-bottom:2px;}
  .kpi-sub{font-size:11.5px;color:var(--muted);}
  .kpi-value{font-family:'Syne',sans-serif;font-weight:800;font-size:20px;}
  .timeline{position:relative;padding-left:26px;}
  .timeline::before{content:'';position:absolute;left:7px;top:0;bottom:0;width:2px;background:var(--border);}
  .timeline-item{position:relative;padding-bottom:18px;}
  .timeline-dot{position:absolute;left:-22px;top:4px;width:12px;height:12px;border-radius:50%;border:2px solid var(--bg);}
  .timeline-dot.green{background:var(--accent);}
  .timeline-dot.blue{background:var(--accent2);}
  .timeline-dot.yellow{background:var(--accent3);}
  .timeline-dot.red{background:var(--accent4);}
  .timeline-title{font-size:13px;font-weight:600;color:var(--text);margin-bottom:3px;}
  .timeline-sub{font-size:11.5px;color:var(--muted);}
  .metric-row{display:flex;}
  .metric-big{flex:1;padding:18px;text-align:center;border-right:1px solid var(--border);}
  .metric-big:last-child{border-right:none;}
  .metric-big-val{font-family:'Syne',sans-serif;font-weight:800;font-size:28px;color:var(--text);line-height:1;}
  .metric-big-label{font-size:11.5px;color:var(--muted);margin-top:6px;}
  .online-dot{width:8px;height:8px;border-radius:50%;background:var(--accent);display:inline-block;animation:pulse 2s infinite;}
  .offline-dot{width:8px;height:8px;border-radius:50%;background:var(--muted);display:inline-block;}
  .session-avatar{width:28px;height:28px;border-radius:50%;display:inline-flex;align-items:center;justify-content:center;font-size:10px;font-weight:700;color:#fff;font-family:'Syne',sans-serif;margin-right:8px;vertical-align:middle;}
  .toast{position:fixed;top:72px;right:22px;background:var(--surface);border:1px solid var(--accent);color:var(--accent);padding:12px 18px;border-radius:10px;font-size:13px;z-index:999;animation:fadeUp .3s ease;box-shadow:0 8px 32px rgba(0,212,161,.15);}
  @keyframes fadeUp{from{opacity:0;transform:translateY(14px);}to{opacity:1;transform:translateY(0);}}
  @keyframes pulse{0%,100%{opacity:1;transform:scale(1);}50%{opacity:.5;transform:scale(.8);}}
  ::-webkit-scrollbar{width:4px;}
  ::-webkit-scrollbar-track{background:var(--bg);}
  ::-webkit-scrollbar-thumb{background:var(--border);border-radius:4px;}
</style>
</head>
<body>

<!-- ════════════════════════════
     AUTH SCREEN
════════════════════════════ -->
<div class="auth-screen" id="authScreen">
  <div class="auth-box">
    <div class="auth-top">
      <div class="auth-logo">🎓</div>
      <div class="auth-title">UR-ImpactOS</div>
      <div class="auth-sub">University of Rwanda · Research &amp; Innovation Platform</div>
    </div>

    <div class="auth-tabs">
      <div class="auth-tab active" id="tabLogin" onclick="switchTab('login')">Sign In</div>
      <div class="auth-tab" id="tabRegister" onclick="switchTab('register')">Register</div>
    </div>

    <div class="auth-body">

      <!-- LOGIN PANEL -->
      <div class="auth-panel active" id="panelLogin">
        <div class="auth-error" id="loginError"></div>
        <div class="form-group">
          <label class="form-label">Email Address</label>
          <input type="email" id="loginEmail" placeholder="you@ur.ac.rw" />
        </div>
        <div class="form-group">
          <label class="form-label">Password</label>
          <input type="password" id="loginPassword" placeholder="••••••••" onkeydown="if(event.key==='Enter')handleLogin()" />
        </div>
        <button class="btn-full" onclick="handleLogin()">Sign In to Platform →</button>
        <div class="auth-msg">Don't have an account? <a href="#" onclick="switchTab('register');return false" style="color:var(--accent);text-decoration:none">Register here</a></div>
        <div class="auth-msg" style="margin-top:10px;padding:8px;background:var(--surface2);border-radius:8px;font-size:11px;color:var(--muted)">
          🔑 Demo admin login: <strong style="color:var(--text)">admin@ur.ac.rw</strong> / <strong style="color:var(--text)">admin123</strong>
        </div>
      </div>

      <!-- REGISTER PANEL -->
      <div class="auth-panel" id="panelRegister">
        <div class="auth-error" id="regError"></div>
        <div class="auth-success" id="regSuccess"></div>
        <div class="role-info">🔐 Fill in your details to create an account. Admins can see all registered users and sign-in activity.</div>
        <div class="form-row">
          <div class="form-group">
            <label class="form-label">First Name</label>
            <input id="regFirst" placeholder="Jean" />
          </div>
          <div class="form-group">
            <label class="form-label">Last Name</label>
            <input id="regLast" placeholder="Uwimana" />
          </div>
        </div>
        <div class="form-group">
          <label class="form-label">Institutional Email</label>
          <input type="email" id="regEmail" placeholder="you@ur.ac.rw" />
        </div>
        <div class="form-row">
          <div class="form-group">
            <label class="form-label">College</label>
            <select id="regCollege">
              <option value="">Select…</option>
              <option>College of Science &amp; Technology</option>
              <option>College of Medicine &amp; Health Sciences</option>
              <option>College of Agriculture &amp; Vet. Medicine</option>
              <option>School of Finance &amp; Economics</option>
              <option>College of Arts &amp; Social Sciences</option>
              <option>Research Office / Administration</option>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label">Role</label>
            <select id="regRole">
              <option value="">Select…</option>
              <option>Researcher / Lecturer</option>
              <option>PhD Student</option>
              <option>MSc Student</option>
              <option>Dean</option>
              <option>Ethics Board Reviewer</option>
              <option>Research Office Staff</option>
            </select>
          </div>
        </div>
        <div class="form-group">
          <label class="form-label">Password</label>
          <input type="password" id="regPassword" placeholder="Min. 8 characters" />
        </div>
        <button class="btn-full" onclick="handleRegister()">Create Account →</button>
        <div class="auth-msg">Already have an account? <a href="#" onclick="switchTab('login');return false" style="color:var(--accent);text-decoration:none">Sign in</a></div>
      </div>

    </div>
  </div>
</div>

<!-- ════════════════════════════
     APP SHELL
════════════════════════════ -->
<div class="app-shell" id="appShell">

  <aside class="sidebar">
    <div class="logo-area">
      <div class="logo-badge">
        <div class="logo-icon">🎓</div>
        <div>
          <div class="logo-text">UR-ImpactOS</div>
          <div class="logo-sub">University of Rwanda</div>
        </div>
      </div>
    </div>

    <nav>
      <div class="nav-item active" onclick="showSection('dashboard',this)">
        <span class="nav-icon">📊</span> Command Dashboard
      </div>
      <div class="nav-item" onclick="showSection('ethics',this)">
        <span class="nav-icon">⚖️</span> Ethics Clearance
        <span class="nav-badge">7</span>
      </div>
      <div class="nav-item" onclick="showSection('projects',this)">
        <span class="nav-icon">🔬</span> Research Projects
      </div>
      <div class="nav-item admin-only" id="usersNavItem" onclick="showSection('users',this)" style="display:none">
        <span class="nav-icon">👥</span> User Management
      </div>
    </nav>

    <div class="sidebar-footer">
      <div class="user-card">
        <div class="user-avatar" id="sideAvatar">--</div>
        <div class="user-info">
          <div class="uname" id="sideName">—</div>
          <div class="urole" id="sideRole">—</div>
        </div>
        <button class="logout-btn" title="Sign out" onclick="handleLogout()">⏻</button>
      </div>
    </div>
  </aside>

  <main class="main">
    <header class="topbar">
      <div class="page-title" id="pageTitle">Command Dashboard</div>
      <div class="topbar-right">
        <span id="topbarOnline" style="font-size:12px;color:var(--accent)"></span>
        <div class="notif-dot"></div>
        <button style="background:var(--surface2);border:1px solid var(--border);color:var(--muted);padding:7px 12px;border-radius:8px;cursor:pointer;font-size:12px;font-family:'DM Sans',sans-serif;">📥 Export</button>
      </div>
    </header>

    <div class="content">

      <!-- DASHBOARD -->
      <section class="section active" id="dashboard">
        <div class="stats-grid">
          <div class="stat-card">
            <div class="stat-label">Active Research Projects</div>
            <div class="stat-value">247</div>
            <div class="stat-delta delta-up">▲ 14% this semester</div>
            <div class="stat-icon">🔬</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">External Funding (USD)</div>
            <div class="stat-value">$3.8M</div>
            <div class="stat-delta delta-up">▲ 22% YoY</div>
            <div class="stat-icon">💰</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">Avg. Ethics Clearance</div>
            <div class="stat-value">18d</div>
            <div class="stat-delta delta-up">▲ Improved from 34d</div>
            <div class="stat-icon">⚖️</div>
          </div>
        </div>

        <div class="card">
          <div class="metric-row">
            <div class="metric-big">
              <div class="metric-big-val">412</div>
              <div class="metric-big-label">Publications YTD</div>
            </div>
            <div class="metric-big">
              <div class="metric-big-val" style="color:var(--accent)">89%</div>
              <div class="metric-big-label">Ethics Compliance</div>
            </div>
            <div class="metric-big">
              <div class="metric-big-val">72%</div>
              <div class="metric-big-label">Startup Survival</div>
            </div>
            <div class="metric-big">
              <div class="metric-big-val" style="color:var(--accent3)">$1.2M</div>
              <div class="metric-big-label">Revenue from Research</div>
            </div>
          </div>
        </div>

        <div class="grid-6-4">
          <div class="card">
            <div class="card-header">
              <span class="card-title">Publications by College</span>
              <span class="badge badge-blue">2025 YTD</span>
            </div>
            <div class="card-body">
              <div class="college-row">
                <div class="college-name">Science &amp; Technology</div>
                <div class="college-bar-wrap"><div class="progress-wrap"><div class="progress-bar bar-blue" style="width:85%"></div></div></div>
                <div class="college-val">148</div>
              </div>
              <div class="college-row">
                <div class="college-name">Medicine &amp; Health</div>
                <div class="college-bar-wrap"><div class="progress-wrap"><div class="progress-bar bar-green" style="width:72%"></div></div></div>
                <div class="college-val">125</div>
              </div>
              <div class="college-row">
                <div class="college-name">Agriculture &amp; Vet.</div>
                <div class="college-bar-wrap"><div class="progress-wrap"><div class="progress-bar bar-yellow" style="width:54%"></div></div></div>
                <div class="college-val">94</div>
              </div>
              <div class="college-row">
                <div class="college-name">Finance &amp; Economics</div>
                <div class="college-bar-wrap"><div class="progress-wrap"><div class="progress-bar bar-red" style="width:26%"></div></div></div>
                <div class="college-val">45</div>
              </div>
            </div>
          </div>

          <div class="card">
            <div class="card-header"><span class="card-title">Strategic KPIs</span></div>
            <div class="card-body">
              <div class="kpi-ring">
                <div class="ring-visual" style="background:rgba(0,212,161,.1);color:var(--accent);border:2px solid var(--accent)">94%</div>
                <div class="kpi-info">
                  <div class="kpi-name">Research Quality</div>
                  <div class="kpi-sub">Peer-reviewed journals</div>
                </div>
                <div class="kpi-value" style="color:var(--accent)">94%</div>
              </div>
              <div class="kpi-ring">
                <div class="ring-visual" style="background:rgba(79,142,247,.1);color:var(--accent2);border:2px solid var(--accent2)">68%</div>
                <div class="kpi-info">
                  <div class="kpi-name">Funding Utilization</div>
                  <div class="kpi-sub">Eligible researchers applying</div>
                </div>
                <div class="kpi-value" style="color:var(--accent2)">68%</div>
              </div>
              <div class="kpi-ring">
                <div class="ring-visual" style="background:rgba(247,111,79,.1);color:var(--accent4);border:2px solid var(--accent4)">34%</div>
                <div class="kpi-info">
                  <div class="kpi-name">Commercialization</div>
                  <div class="kpi-sub">Research reaching market</div>
                </div>
                <div class="kpi-value" style="color:var(--accent4)">34%</div>
              </div>
            </div>
          </div>
        </div>

        <div class="card">
          <div class="card-header"><span class="card-title">Action Required</span><span class="badge badge-red">3 urgent</span></div>
          <div class="card-body" style="padding:16px">
            <div class="alert alert-err">⚠️ Ethics review overdue: BIO-2025-44 — 32 days without action (Reviewer: Prof. Nkusi)</div>
            <div class="alert alert-warn">📅 Grant deadline in 3 days: Wellcome Trust Africa Initiative — $500K at stake</div>
            <div class="alert alert-ok">✅ New MoU signed: Rwanda Coding Academy — Industry partnership now active</div>
          </div>
        </div>
      </section>

      <!-- ETHICS -->
      <section class="section" id="ethics">
        <div class="stats-grid">
          <div class="stat-card">
            <div class="stat-label">Pending Review</div>
            <div class="stat-value">7</div>
            <div class="stat-delta delta-down">▼ 2 overdue</div>
            <div class="stat-icon">⏳</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">Approved This Month</div>
            <div class="stat-value">23</div>
            <div class="stat-delta delta-up">▲ On track</div>
            <div class="stat-icon">✅</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">Avg. Review Time</div>
            <div class="stat-value">18d</div>
            <div class="stat-delta delta-up">Target: 21d ✓</div>
            <div class="stat-icon">📅</div>
          </div>
        </div>

        <div class="grid-6-4">
          <div class="card">
            <div class="card-header"><span class="card-title">Clearance Queue</span></div>
            <table>
              <thead><tr><th>Ref</th><th>Research Title</th><th>Researcher</th><th>Days</th><th>Status</th><th>Reviewer</th></tr></thead>
              <tbody>
                <tr>
                  <td><code style="color:var(--accent2);font-size:11px">BIO-2025-44</code></td>
                  <td>Malaria vaccine efficacy in under-5s</td>
                  <td>Dr. J. Uwimana</td>
                  <td style="color:var(--accent4);font-weight:700">32d ⚠️</td>
                  <td><span class="badge badge-red">Overdue</span></td>
                  <td>Prof. Nkusi</td>
                </tr>
                <tr>
                  <td><code style="color:var(--accent2);font-size:11px">SOC-2025-18</code></td>
                  <td>Urban poverty in Kigali households</td>
                  <td>M. Ingabire (PhD)</td>
                  <td>20d</td>
                  <td><span class="badge badge-yellow">Under Review</span></td>
                  <td>Dr. Habimana</td>
                </tr>
                <tr>
                  <td><code style="color:var(--accent2);font-size:11px">AGR-2025-09</code></td>
                  <td>Soil microbiome &amp; cassava yield</td>
                  <td>Dr. F. Nzeyimana</td>
                  <td>16d</td>
                  <td><span class="badge badge-yellow">Under Review</span></td>
                  <td>Dr. Mutoni</td>
                </tr>
                <tr>
                  <td><code style="color:var(--accent2);font-size:11px">CS-2025-31</code></td>
                  <td>Facial recognition bias — Rwanda</td>
                  <td>A. Munezero (MSc)</td>
                  <td>10d</td>
                  <td><span class="badge badge-blue">Assigned</span></td>
                  <td>Dr. Kalisa</td>
                </tr>
                <tr>
                  <td><code style="color:var(--accent2);font-size:11px">MED-2025-55</code></td>
                  <td>HIV adherence — digital intervention</td>
                  <td>Dr. C. Bizimana</td>
                  <td>7d</td>
                  <td><span class="badge badge-blue">Assigned</span></td>
                  <td>Prof. Nsabimana</td>
                </tr>
                <tr>
                  <td><code style="color:var(--accent2);font-size:11px">ENV-2025-06</code></td>
                  <td>Methane emissions — Lake Kivu</td>
                  <td>Dr. A. Gakwaya</td>
                  <td>2d</td>
                  <td><span class="badge badge-grey">New</span></td>
                  <td style="color:var(--accent4)">Unassigned</td>
                </tr>
              </tbody>
            </table>
          </div>

          <div class="card">
            <div class="card-header"><span class="card-title">Review Activity</span></div>
            <div class="card-body">
              <div class="timeline">
                <div class="timeline-item"><div class="timeline-dot green"></div><div class="timeline-title">CS-2025-29 Approved</div><div class="timeline-sub">AI in healthcare · Today 09:14</div></div>
                <div class="timeline-item"><div class="timeline-dot blue"></div><div class="timeline-title">MED-2025-55 Assigned</div><div class="timeline-sub">To Prof. Nsabimana · Yesterday</div></div>
                <div class="timeline-item"><div class="timeline-dot yellow"></div><div class="timeline-title">SOC-2025-18 Revision Requested</div><div class="timeline-sub">Consent forms need update · 3 days ago</div></div>
                <div class="timeline-item"><div class="timeline-dot red"></div><div class="timeline-title">BIO-2025-44 Delay Alert Sent</div><div class="timeline-sub">Automated reminder dispatched · 4 days ago</div></div>
                <div class="timeline-item"><div class="timeline-dot green"></div><div class="timeline-title">AGR-2025-07 Approved</div><div class="timeline-sub">Pesticide residue study · 5 days ago</div></div>
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- PROJECTS -->
      <section class="section" id="projects">
        <div class="stats-grid">
          <div class="stat-card">
            <div class="stat-label">Total Projects</div>
            <div class="stat-value">247</div>
            <div class="stat-delta delta-up">▲ 14% vs last semester</div>
            <div class="stat-icon">🔬</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">Funded Projects</div>
            <div class="stat-value">89</div>
            <div class="stat-delta">36% of total</div>
            <div class="stat-icon">💰</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">Unfunded Projects</div>
            <div class="stat-value">158</div>
            <div class="stat-delta delta-down">Need funding matches</div>
            <div class="stat-icon">📋</div>
          </div>
        </div>
        <div class="card">
          <div class="card-header">
            <span class="card-title">Research Project Registry</span>
            <input style="width:200px;padding:7px 12px;font-size:12px" placeholder="🔍 Search…" />
          </div>
          <table>
            <thead><tr><th>ID</th><th>Title</th><th>Lead Researcher</th><th>College</th><th>Funding</th><th>Ethics</th><th>Stage</th></tr></thead>
            <tbody>
              <tr>
                <td><code style="color:var(--accent2);font-size:11px">RP-2025-001</code></td>
                <td>AI-Based Crop Disease Detection</td><td>Dr. F. Nzeyimana</td><td>CAVM</td>
                <td><span class="badge badge-green">Funded $120K</span></td>
                <td><span class="badge badge-green">Cleared</span></td>
                <td><span class="badge badge-blue">Pilot</span></td>
              </tr>
              <tr>
                <td><code style="color:var(--accent2);font-size:11px">RP-2025-002</code></td>
                <td>Blockchain Land Registry Security</td><td>M. Gasana (PhD)</td><td>CST</td>
                <td><span class="badge badge-yellow">Pending IDRC</span></td>
                <td><span class="badge badge-green">Cleared</span></td>
                <td><span class="badge badge-yellow">Prototype</span></td>
              </tr>
              <tr>
                <td><code style="color:var(--accent2);font-size:11px">RP-2025-003</code></td>
                <td>Maternal Mental Health — Rural Rwanda</td><td>Dr. A. Uwimana</td><td>CMHS</td>
                <td><span class="badge badge-green">Funded $85K</span></td>
                <td><span class="badge badge-yellow">In Review</span></td>
                <td><span class="badge badge-grey">Concept</span></td>
              </tr>
              <tr>
                <td><code style="color:var(--accent2);font-size:11px">RP-2025-004</code></td>
                <td>Fintech Inclusion for Unbanked Women</td><td>Prof. G. Igiraneza</td><td>SFE</td>
                <td><span class="badge badge-red">Unfunded</span></td>
                <td><span class="badge badge-green">Cleared</span></td>
                <td><span class="badge badge-green">Market</span></td>
              </tr>
              <tr>
                <td><code style="color:var(--accent2);font-size:11px">RP-2025-005</code></td>
                <td>Methane Energy from Lake Kivu</td><td>Dr. E. Karangwa</td><td>CST</td>
                <td><span class="badge badge-green">Funded $230K</span></td>
                <td><span class="badge badge-grey">Pending</span></td>
                <td><span class="badge badge-yellow">Prototype</span></td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>

      <!-- USER MANAGEMENT (admin only) -->
      <section class="section" id="users">
        <div class="stats-grid">
          <div class="stat-card">
            <div class="stat-label">Registered Users</div>
            <div class="stat-value" id="totalUsersCount">1</div>
            <div class="stat-delta delta-up">▲ Growing</div>
            <div class="stat-icon">👥</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">Currently Online</div>
            <div class="stat-value" id="onlineCount" style="color:var(--accent)">1</div>
            <div class="stat-delta" style="color:var(--accent)">● Live sessions</div>
            <div class="stat-icon">🟢</div>
          </div>
          <div class="stat-card">
            <div class="stat-label">Total Sign-ins Logged</div>
            <div class="stat-value" id="totalLoginsCount">0</div>
            <div class="stat-delta">All time</div>
            <div class="stat-icon">📋</div>
          </div>
        </div>

        <div class="card">
          <div class="card-header">
            <span class="card-title">Registered Users</span>
            <span class="badge badge-green" id="liveLabel">● Live</span>
          </div>
          <table>
            <thead>
              <tr><th>User</th><th>Email</th><th>College</th><th>Role</th><th>Registered</th><th>Last Sign In</th><th>Status</th></tr>
            </thead>
            <tbody id="usersTableBody"></tbody>
          </table>
        </div>

        <div class="card">
          <div class="card-header"><span class="card-title">Sign-in Activity Log</span></div>
          <div class="card-body">
            <div class="timeline" id="loginTimeline">
              <div style="color:var(--muted);font-size:13px">No activity logged yet.</div>
            </div>
          </div>
        </div>
      </section>

    </div>
  </main>
</div>

<script>
// ── DATA ──────────────────────────────────────────────────
const ADMIN_SEED = {
  email:'admin@ur.ac.rw', password:'admin123',
  firstName:'Admin', lastName:'UR',
  college:'Research Office / Administration',
  role:'Administrator',
  registered: new Date(Date.now()-60*24*3600000).toISOString(),
  lastLogin: null, online: false, isAdmin: true
};

function getUsers() {
  let users = [];
  try { users = JSON.parse(localStorage.getItem('ur_users')||'[]'); } catch(e) {}
  if (!users.find(u=>u.email===ADMIN_SEED.email)) users.unshift(ADMIN_SEED);
  return users;
}
function saveUsers(u) { localStorage.setItem('ur_users', JSON.stringify(u)); }
function getLog() {
  try { return JSON.parse(localStorage.getItem('ur_log')||'[]'); } catch(e) { return []; }
}
function saveLog(l) { localStorage.setItem('ur_log', JSON.stringify(l)); }

let currentUser = null;

// ── AUTH ─────────────────────────────────────────────────
function switchTab(tab) {
  ['login','register'].forEach(t=>{
    document.getElementById('tab'+cap(t)).classList.toggle('active',t===tab);
    document.getElementById('panel'+cap(t)).classList.toggle('active',t===tab);
  });
  ['loginError','regError','regSuccess'].forEach(id=>document.getElementById(id).style.display='none');
}
function cap(s){return s[0].toUpperCase()+s.slice(1);}

function showErr(id,msg){const e=document.getElementById(id);e.textContent='⚠️ '+msg;e.style.display='flex';}
function showOk(id,msg){const e=document.getElementById(id);e.textContent='✅ '+msg;e.style.display='flex';}

function handleLogin() {
  const email = document.getElementById('loginEmail').value.trim().toLowerCase();
  const pass = document.getElementById('loginPassword').value;
  document.getElementById('loginError').style.display='none';
  if (!email||!pass){showErr('loginError','Please fill in all fields.');return;}
  const users = getUsers();
  const user = users.find(u=>u.email===email && u.password===pass);
  if (!user){showErr('loginError','Incorrect email or password.');return;}
  const now = new Date().toISOString();
  user.lastLogin = now; user.online = true;
  saveUsers(users);
  const log = getLog();
  log.unshift({name:user.firstName+' '+user.lastName, email:user.email, role:user.role, time:now});
  if (log.length>50) log.pop();
  saveLog(log);
  currentUser = user;
  launchApp();
}

function handleRegister() {
  const first = document.getElementById('regFirst').value.trim();
  const last  = document.getElementById('regLast').value.trim();
  const email = document.getElementById('regEmail').value.trim().toLowerCase();
  const college = document.getElementById('regCollege').value;
  const role    = document.getElementById('regRole').value;
  const pass    = document.getElementById('regPassword').value;
  document.getElementById('regError').style.display='none';
  document.getElementById('regSuccess').style.display='none';
  if (!first||!last||!email||!college||!role||!pass){showErr('regError','All fields are required.');return;}
  if (pass.length<8){showErr('regError','Password must be at least 8 characters.');return;}
  if (!email.includes('@')){showErr('regError','Enter a valid email address.');return;}
  const users = getUsers();
  if (users.find(u=>u.email===email)){showErr('regError','This email is already registered.');return;}
  users.push({email,password:pass,firstName:first,lastName:last,college,role,
    registered:new Date().toISOString(),lastLogin:null,online:false,isAdmin:false});
  saveUsers(users);
  showOk('regSuccess','Account created successfully! You can now sign in.');
  setTimeout(()=>switchTab('login'),1800);
}

function handleLogout() {
  if (currentUser) {
    const users = getUsers();
    const u = users.find(u=>u.email===currentUser.email);
    if (u){u.online=false;saveUsers(users);}
  }
  currentUser = null;
  document.getElementById('appShell').classList.remove('visible');
  document.getElementById('authScreen').style.display='flex';
  document.getElementById('loginEmail').value='';
  document.getElementById('loginPassword').value='';
  // hide admin nav
  document.getElementById('usersNavItem').style.display='none';
}

// ── LAUNCH ───────────────────────────────────────────────
function launchApp() {
  document.getElementById('authScreen').style.display='none';
  document.getElementById('appShell').classList.add('visible');
  const initials = (currentUser.firstName[0]||'')+(currentUser.lastName[0]||'');
  document.getElementById('sideAvatar').textContent = initials.toUpperCase();
  document.getElementById('sideName').textContent = currentUser.firstName+' '+currentUser.lastName;
  document.getElementById('sideRole').textContent = currentUser.role;
  const users = getUsers();
  const online = users.filter(u=>u.online).length;
  document.getElementById('topbarOnline').textContent = online+' online';
  if (currentUser.isAdmin) {
    document.getElementById('usersNavItem').style.display='flex';
  }
  showToast('Welcome, '+currentUser.firstName+'!');
}

// ── NAVIGATION ───────────────────────────────────────────
const titles = {dashboard:'VC Command Dashboard',ethics:'Ethics Clearance Tracking',projects:'Research Project Registry',users:'User Management'};
function showSection(id,el) {
  document.querySelectorAll('.section').forEach(s=>s.classList.remove('active'));
  document.querySelectorAll('.nav-item').forEach(n=>n.classList.remove('active'));
  document.getElementById(id).classList.add('active');
  if(el) el.classList.add('active');
  document.getElementById('pageTitle').textContent = titles[id]||id;
  if (id==='users') renderUsers();
}

// ── USERS TABLE ─────────────────────────────────────────
const palette = ['#00d4a1','#4f8ef7','#f7c948','#f76f4f','#c084fc','#fb923c','#34d399','#60a5fa'];
function renderUsers() {
  const users = getUsers();
  const log   = getLog();
  document.getElementById('totalUsersCount').textContent = users.length;
  document.getElementById('onlineCount').textContent = users.filter(u=>u.online).length;
  document.getElementById('totalLoginsCount').textContent = log.length;

  document.getElementById('usersTableBody').innerHTML = users.map((u,i)=>{
    const ini = (u.firstName[0]||'')+(u.lastName[0]||'');
    const col = palette[i%palette.length];
    const reg = fmtDate(u.registered);
    const last = u.lastLogin ? fmtDateTime(u.lastLogin) : '— Never';
    const dot  = u.online
      ? '<span class="online-dot"></span> <span style="color:var(--accent)">Online</span>'
      : '<span class="offline-dot"></span> <span style="color:var(--muted)">Offline</span>';
    const roleBadge = u.isAdmin
      ? '<span class="badge badge-red">Admin</span>'
      : '<span class="badge badge-blue">'+u.role+'</span>';
    return `<tr>
      <td><span class="session-avatar" style="background:${col}">${ini.toUpperCase()}</span>${u.firstName} ${u.lastName}</td>
      <td style="color:var(--muted);font-size:12px">${u.email}</td>
      <td style="font-size:12px">${u.college||'—'}</td>
      <td>${roleBadge}</td>
      <td style="font-size:12px;color:var(--muted)">${reg}</td>
      <td style="font-size:12px">${last}</td>
      <td style="font-size:12px">${dot}</td>
    </tr>`;
  }).join('');

  const dotCls = ['green','blue','yellow','green','blue','yellow'];
  const tl = document.getElementById('loginTimeline');
  if (!log.length) {
    tl.innerHTML = '<div style="color:var(--muted);font-size:13px">No sign-in activity yet.</div>';
  } else {
    tl.innerHTML = log.slice(0,10).map((e,i)=>`
      <div class="timeline-item">
        <div class="timeline-dot ${dotCls[i%dotCls.length]}"></div>
        <div class="timeline-title">${e.name} signed in</div>
        <div class="timeline-sub">${e.role} · ${fmtDateTime(e.time)}</div>
      </div>`).join('');
  }
}

function fmtDate(iso){try{return new Date(iso).toLocaleDateString('en-GB',{day:'numeric',month:'short',year:'numeric'});}catch(e){return '—';}}
function fmtDateTime(iso){try{return new Date(iso).toLocaleString('en-GB',{day:'numeric',month:'short',hour:'2-digit',minute:'2-digit'});}catch(e){return '—';}}

// ── TOAST ────────────────────────────────────────────────
function showToast(msg) {
  const t=document.createElement('div');
  t.className='toast'; t.textContent='✓ '+msg;
  document.body.appendChild(t);
  setTimeout(()=>t.remove(),3500);
}

// Init storage if empty
if (!localStorage.getItem('ur_users')) saveUsers([ADMIN_SEED]);
</script>
</body>
</html>
