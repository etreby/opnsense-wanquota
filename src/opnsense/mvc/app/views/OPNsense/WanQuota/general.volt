<script src="{{ cache_safe('/ui/js/chart.umd.min.js') }}"></script>
<style>
.wq-shell{--wq-blue:#3b82f6;--wq-indigo:#6366f1;--wq-cyan:#06b6d4;--wq-green:#10b981;--wq-amber:#f59e0b;--wq-red:#ef4444;--wq-ink:#0f172a;font-feature-settings:"cv02","cv03","cv04","cv11"}
.wq-hero{padding:26px 28px;border-radius:16px;background:linear-gradient(135deg,#0f172a 0%,#1e293b 55%,#1e3a8a 100%);color:#fff;margin-bottom:20px;box-shadow:0 14px 32px -4px rgba(15,23,42,.22);position:relative;overflow:hidden}
.wq-hero::before{content:'';position:absolute;top:-50%;right:-20%;width:320px;height:320px;border-radius:50%;background:radial-gradient(circle,rgba(59,130,246,.25),transparent 70%);pointer-events:none}
.wq-hero h2{margin:0 0 6px;font-weight:700;letter-spacing:-.3px;font-size:24px}
.wq-hero p{margin:0;opacity:.82;font-size:13.5px}
.wq-version{margin-top:10px;font-size:11px;opacity:.7;letter-spacing:.4px;display:inline-flex;align-items:center;gap:6px;background:rgba(255,255,255,.1);padding:2px 10px;border-radius:20px}
.wq-hero-tools{float:right;display:flex;gap:8px}
.wq-hero-tools .btn{background:rgba(255,255,255,.12);color:#fff;border:1px solid rgba(255,255,255,.25);border-radius:8px;backdrop-filter:blur(6px);transition:all .18s ease}
.wq-hero-tools .btn:hover{background:rgba(255,255,255,.24);color:#fff;border-color:rgba(255,255,255,.45);transform:translateY(-1px)}
.wq-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(260px,1fr));gap:16px;margin:16px 0}
.wq-card{background:var(--background-color,#fff);border:1px solid rgba(148,163,184,.22);border-radius:14px;padding:18px;box-shadow:0 4px 14px -2px rgba(15,23,42,.06);transition:box-shadow .2s ease,border-color .2s ease}
.wq-card:hover{border-color:rgba(59,130,246,.32);box-shadow:0 8px 24px -4px rgba(15,23,42,.09)}
.wq-card h3{font-size:15px;font-weight:600;margin:0 0 12px;color:inherit;letter-spacing:-.2px}
.wq-metric{font-size:28px;font-weight:700;line-height:1.15;letter-spacing:-.5px;font-variant-numeric:tabular-nums}
.wq-muted{opacity:.7;font-size:12px}
.wq-progress{height:9px;background:rgba(148,163,184,.18);border-radius:10px;overflow:hidden;margin:12px 0}
.wq-progress span{display:block;height:100%;border-radius:10px;background:linear-gradient(90deg,var(--wq-blue),var(--wq-cyan))}
.wq-chart{position:relative;height:290px}
.wq-chart-sm{position:relative;height:180px}
.wq-section{margin-top:24px}
.wq-section-title{display:flex;align-items:center;justify-content:space-between;margin-bottom:12px}
.wq-section-title h3{margin:0;font-weight:600}
.wq-health-dot{display:inline-block;width:9px;height:9px;border-radius:50%;margin-right:7px}
.wq-toolbar{display:flex;gap:8px;align-items:center;flex-wrap:wrap}
.wq-table-wrap{overflow-x:auto}
.wq-card .table{margin-bottom:0}
.wq-card .table th{font-size:11px;text-transform:uppercase;letter-spacing:.5px;opacity:.75;border-bottom:1px solid rgba(148,163,184,.25)}
.wq-card .table td{vertical-align:middle}
.wq-risk-on_track{color:var(--wq-green)}
.wq-risk-watch{color:var(--wq-amber)}
.wq-risk-high,.wq-risk-exceeded{color:var(--wq-red)}
.wq-action-box{padding:12px 14px;border-left:4px solid var(--wq-blue);background:rgba(59,130,246,.08);border-radius:8px;display:flex;align-items:center;flex-wrap:wrap;gap:10px}
.wq-wallboard .navbar,.wq-wallboard #maintabs,.wq-wallboard .wq-exact{display:none!important}
.wq-wallboard .wq-chart{height:38vh}
.wq-contrast .wq-card{border:2px solid currentColor;box-shadow:none}
.wq-drill{cursor:pointer;border-bottom:1px dotted currentColor;text-decoration:none;transition:color .15s ease}
.wq-drill:hover,.wq-drill:focus{text-decoration:none;border-bottom-style:solid;color:var(--wq-blue)}
.wq-drill-head{display:flex;align-items:flex-start;justify-content:space-between;gap:16px;flex-wrap:wrap;padding:16px 18px;margin-bottom:16px;border-left:4px solid var(--wq-blue);background:rgba(59,130,246,.08);border-radius:10px}
.wq-drill-metric{text-align:right}
.wq-share{height:8px;background:rgba(148,163,184,.2);border-radius:8px;overflow:hidden;min-width:64px}
.wq-share span{display:block;height:100%;border-radius:8px}
.wq-unattributed td{opacity:.7}
.wq-switch{display:inline-flex;align-items:center;gap:7px;margin:0;font-weight:400;cursor:pointer}
.wq-limit{display:flex;flex-direction:column;gap:8px}
.wq-limit-head{display:flex;align-items:center;gap:9px}
.wq-limit-head h3{margin:0;flex:1 1 auto;font-size:15px}
.wq-limit-row{display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.wq-limit-row select,.wq-limit-row input{max-width:132px}
.wq-pill{display:inline-block;padding:2px 9px;border-radius:12px;font-size:11px;background:rgba(148,163,184,.18);font-weight:500}
.wq-pill-ok{background:rgba(16,185,129,.18);color:var(--wq-green)}
.wq-pill-warn{background:rgba(245,158,11,.18);color:var(--wq-amber)}
.wq-limit-off{opacity:.55}
.wq-steps{list-style:none;display:flex;flex-wrap:wrap;gap:6px;padding:0;margin:0 0 16px}
.wq-steps li{display:flex;align-items:center;gap:7px;padding:7px 14px;border-radius:20px;background:rgba(148,163,184,.14);font-size:12px;cursor:pointer;white-space:nowrap;transition:all .18s ease}
.wq-steps li span{display:inline-flex;align-items:center;justify-content:center;width:20px;height:20px;border-radius:50%;background:rgba(148,163,184,.3);font-weight:700;font-size:11px}
.wq-steps li.active{background:var(--wq-blue);color:#fff}
.wq-steps li.active span{background:#ffffff35}
.wq-steps li.done span{background:var(--wq-green);color:#fff}
.wq-subtabs{margin-bottom:18px}
.wq-subtabs>li>a{border-radius:24px;padding:8px 20px;font-size:13px;font-weight:500}
.wq-why{padding:16px 18px;border-left:4px solid var(--wq-blue);background:rgba(59,130,246,.08);border-radius:10px}
.wq-why h3{margin:0 0 4px;font-size:17px}
.wq-why ol{margin:10px 0 0 18px;padding:0}
.wq-why li{margin:3px 0}
.wq-why-tags{display:flex;gap:8px;flex-wrap:wrap;margin:8px 0}
.wq-shares{margin-top:10px;font-size:12px}
.wq-share-row{display:flex;align-items:center;gap:8px;padding:3px 0}
.wq-share-dot{width:9px;height:9px;border-radius:50%;flex:0 0 auto}
.wq-share-name{flex:1 1 auto;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.wq-share-pct{font-weight:700;flex:0 0 auto}
.wq-share-others .wq-share-name{opacity:.7;font-style:italic}
.wq-live{margin:4px 0 0}
.wq-live-row{display:flex;gap:12px;flex-wrap:wrap}
.wq-live-card{flex:1 1 220px;padding:12px 16px;border:1px solid rgba(148,163,184,.22);border-radius:12px;background:var(--background-color,#fff);box-shadow:0 2px 8px rgba(15,23,42,.04)}
.wq-live-name{font-weight:700;font-size:13px;margin-bottom:4px}
.wq-live-pair{display:flex;gap:16px;font-variant-numeric:tabular-nums}
.wq-live-down{color:var(--wq-blue);font-weight:700}
.wq-live-up{color:var(--wq-green);font-weight:700}
.wq-catalogue-split{grid-column:1/-1;margin:6px 0 0;padding:10px 14px;border-left:4px solid var(--wq-blue);background:rgba(59,130,246,.08);border-radius:8px}
.wq-shell input[type=checkbox]{appearance:none;-webkit-appearance:none;position:relative;width:42px;height:24px;margin:0;border-radius:24px;background:rgba(148,163,184,.35);border:none;cursor:pointer;transition:background .18s ease;vertical-align:middle;flex:0 0 auto}
.wq-shell input[type=checkbox]::after{content:'';position:absolute;top:2px;left:2px;width:20px;height:20px;border-radius:50%;background:#fff;box-shadow:0 1px 4px rgba(0,0,0,.25);transition:transform .18s ease}
.wq-shell input[type=checkbox]:checked{background:var(--wq-green)}
.wq-shell input[type=checkbox]:checked::after{transform:translateX(18px)}
.wq-shell input[type=checkbox]:disabled{opacity:.45;cursor:not-allowed}
.wq-shell input[type=checkbox]:focus-visible{outline:2px solid var(--wq-blue);outline-offset:2px}
.wq-shell td>input[type=checkbox]{display:block}
.wq-shell th.wq-sortable{cursor:pointer;user-select:none;white-space:nowrap}
.wq-shell th.wq-sortable:hover{text-decoration:underline}
.wq-shell th.wq-sorted{color:var(--wq-blue)}
.wq-shell th .wq-arrow{opacity:.75;font-size:10px;margin-left:3px}
.wq-tfilter{display:flex;align-items:center;gap:9px;margin:0 0 8px}
.wq-tfilter input{max-width:230px}
.wq-tcount{font-size:12px;opacity:.68}
.wq-tnorows td{opacity:.7;font-style:italic}
.wq-card-head{display:flex;align-items:flex-start;justify-content:space-between;gap:8px}
.wq-card-head h3{flex:1 1 auto}
.wq-kebab{border:none;background:none;padding:2px 7px;line-height:1;font-size:17px;color:inherit;opacity:.5;cursor:pointer;border-radius:6px;flex:0 0 auto;transition:all .15s ease}
.wq-kebab:hover,.wq-kebab:focus,.wq-kebab[aria-expanded=true]{opacity:1;background:rgba(148,163,184,.2)}
.wq-quota-edit{margin-top:14px;padding-top:14px;border-top:1px solid rgba(148,163,184,.2)}
.wq-quota-edit label{display:block;font-size:11px;font-weight:600;opacity:.75;margin:0 0 3px}
.wq-quota-field{margin-bottom:9px}
.wq-quota-edit input{width:100%}
.wq-quota-preview{font-size:12px;margin:0 0 10px;font-variant-numeric:tabular-nums}
.wq-quota-warn{display:block;color:var(--wq-amber);margin-top:4px}
.wq-total-card{grid-column:1/-1;border-left:4px solid var(--wq-blue)}
.wq-total-split{display:flex;flex-wrap:wrap;gap:24px;margin-top:11px}
.wq-total-part{font-size:11px;opacity:.7;text-transform:uppercase;letter-spacing:.4px}
.wq-total-part b{display:block;font-size:18px;opacity:1;text-transform:none;letter-spacing:0;font-variant-numeric:tabular-nums}
.wq-service-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(280px,1fr));gap:16px;margin:16px 0}
.wq-service-card{background:var(--background-color,#fff);border:1px solid rgba(148,163,184,.22);border-radius:14px;padding:18px;box-shadow:0 4px 16px rgba(15,23,42,.06);display:flex;flex-direction:column;justify-content:space-between;transition:transform .18s ease,box-shadow .18s ease,border-color .18s ease}
.wq-service-card:hover{transform:translateY(-2px);box-shadow:0 10px 28px rgba(15,23,42,.11);border-color:rgba(59,130,246,.45)}
.wq-service-card.wq-service-blocked{border-left:4px solid var(--wq-red);background:linear-gradient(to right,rgba(239,68,68,.05),var(--background-color,#fff))}
.wq-service-card.wq-service-playstation{border-top:3px solid #003791}
.wq-service-card.wq-service-xbox{border-top:3px solid #107c10}
.wq-service-card.wq-service-steam{border-top:3px solid #171a21}
.wq-service-card.wq-service-youtube{border-top:3px solid #ff0000}
.wq-service-card.wq-service-netflix{border-top:3px solid #e50914}
.wq-service-card.wq-service-tiktok{border-top:3px solid #25f4ee}
.wq-service-card-top{display:flex;align-items:flex-start;justify-content:space-between;gap:12px;margin-bottom:12px}
.wq-service-info{display:flex;align-items:center;gap:12px;flex:1 1 auto}
.wq-service-icon{width:46px;height:46px;border-radius:12px;background:rgba(59,130,246,.12);color:var(--wq-blue);display:inline-flex;align-items:center;justify-content:center;font-size:22px;flex-shrink:0}
.wq-service-card.wq-service-blocked .wq-service-icon{background:rgba(239,68,68,.15);color:var(--wq-red)}
.wq-service-title{font-size:16px;font-weight:700;margin:0 0 2px;line-height:1.2}
.wq-service-cat{font-size:11px;opacity:.7;text-transform:uppercase;letter-spacing:.3px}
.wq-service-meta{font-size:12px;margin:8px 0;opacity:.85}
.wq-service-actions{display:flex;align-items:center;justify-content:space-between;gap:8px;padding-top:14px;border-top:1px solid rgba(148,163,184,.18)}
/* --- Apple-Grade Visual Design & Micro-Interactions --- */
.wq-quota-apple-card{display:flex;flex-direction:column;justify-content:space-between;position:relative;overflow:hidden}
.wq-ring-layout{display:flex;align-items:center;gap:18px;margin:10px 0 6px;flex-wrap:wrap}
.wq-ring-container{position:relative;width:104px;height:104px;flex:0 0 104px;display:flex;align-items:center;justify-content:center}
.wq-ring-svg{width:104px;height:104px;transform:rotate(-90deg)}
.wq-ring-bg{fill:none;stroke:rgba(148,163,184,.18);stroke-width:9}
.wq-ring-meter{fill:none;stroke-width:9;stroke-linecap:round;transition:stroke-dashoffset 1s cubic-bezier(.16,1,.3,1),stroke .4s ease}
.wq-ring-content{position:absolute;text-align:center;display:flex;flex-direction:column;align-items:center;justify-content:center;pointer-events:none}
.wq-ring-pct{font-size:19px;font-weight:800;letter-spacing:-.5px;font-variant-numeric:tabular-nums;line-height:1.1}
.wq-ring-label{font-size:9.5px;font-weight:700;opacity:.65;letter-spacing:.5px;text-transform:uppercase;margin-top:2px}
.wq-ring-stats{flex:1 1 120px;display:flex;flex-direction:column;gap:4px}
.wq-metric-sm{font-size:20px;font-weight:700;letter-spacing:-.4px;font-variant-numeric:tabular-nums}
.wq-status-badge{display:inline-flex;align-items:center;gap:5px;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600;letter-spacing:.3px;text-transform:uppercase}
.wq-status-badge-safe{background:rgba(16,185,129,.14);color:#059669}
.wq-status-badge-warning{background:rgba(245,158,11,.14);color:#d97706}
.wq-status-badge-danger{background:rgba(239,68,68,.14);color:#dc2626}
.wq-pillar-nav{display:flex;gap:8px;background:rgba(148,163,184,.14);padding:6px;border-radius:14px;margin-bottom:14px;flex-wrap:wrap;backdrop-filter:blur(10px)}
.wq-pillar-btn{flex:1 1 auto;border:none;background:transparent;color:inherit;font-size:13.5px;font-weight:600;padding:9px 18px;border-radius:10px;cursor:pointer;transition:all .2s cubic-bezier(.16,1,.3,1);display:inline-flex;align-items:center;justify-content:center;gap:8px;opacity:.78}
.wq-pillar-btn:hover{opacity:1;background:rgba(255,255,255,.4)}
.wq-pillar-btn.active{opacity:1;background:var(--background-color,#fff);color:var(--wq-blue);box-shadow:0 4px 14px -2px rgba(15,23,42,.1)}
.wq-pillar-btn i{font-size:14px}
.wq-subtab-hidden{display:none!important}
.wq-omni-bar{display:flex;align-items:center;justify-content:space-between;gap:16px;flex-wrap:wrap;background:var(--background-color,#fff);border:1px solid rgba(148,163,184,.22);border-radius:14px;padding:10px 16px;margin-bottom:16px;box-shadow:0 2px 10px rgba(15,23,42,.03)}
.wq-omni-dates{display:flex;align-items:center;gap:10px;flex-wrap:wrap}
.wq-omni-label{font-size:12px;font-weight:600;opacity:.75;text-transform:uppercase;letter-spacing:.4px}
.wq-range-pills .btn{border-radius:20px;font-size:12px;font-weight:500;padding:4px 12px;transition:all .16s ease}
.wq-range-pills .btn.active{background:var(--wq-blue);color:#fff;border-color:var(--wq-blue)}
.wq-omni-search{position:relative;display:flex;align-items:center;min-width:260px;flex:0 1 340px}
.wq-omni-search input{border-radius:20px;padding-left:32px;padding-right:30px;font-size:12.5px;border:1px solid rgba(148,163,184,.3);transition:all .2s ease}
.wq-omni-search input:focus{border-color:var(--wq-blue);box-shadow:0 0 0 3px rgba(59,130,246,.18)}
.wq-search-icon{position:absolute;left:11px;opacity:.5;font-size:12px;pointer-events:none}
.wq-kbd{position:absolute;right:10px;font-size:10px;font-weight:600;padding:2px 6px;border-radius:4px;background:rgba(148,163,184,.2);border:1px solid rgba(148,163,184,.25);color:inherit;opacity:.7;pointer-events:none}
.wq-pulse-dot{display:inline-block;width:9px;height:9px;border-radius:50%;background:var(--wq-green);margin-right:6px;vertical-align:middle;box-shadow:0 0 0 0 rgba(16,185,129,.7);animation:wq-pulse-wave 2s infinite}
@keyframes wq-pulse-wave{0%{transform:scale(.95);box-shadow:0 0 0 0 rgba(16,185,129,.7)}70%{transform:scale(1);box-shadow:0 0 0 7px rgba(16,185,129,0)}100%{transform:scale(.95);box-shadow:0 0 0 0 rgba(16,185,129,0)}}
.wq-hero-actions{display:flex;gap:8px;margin-top:14px;flex-wrap:wrap}
.wq-hero-btn{background:rgba(255,255,255,.14);border:1px solid rgba(255,255,255,.28);border-radius:20px;padding:6px 16px;color:#fff;font-size:12px;font-weight:600;letter-spacing:.2px;backdrop-filter:blur(8px);transition:all .2s cubic-bezier(.16,1,.3,1);cursor:pointer;display:inline-flex;align-items:center;gap:7px}
.wq-hero-btn:hover{background:rgba(255,255,255,.26);border-color:rgba(255,255,255,.45);transform:translateY(-1px);color:#fff}
.wq-hero-btn.active{background:#ef4444;border-color:#ef4444}
.wq-badge-alert{background:#ef4444;color:#fff;font-size:10px;padding:2px 6px;border-radius:10px;margin-left:5px}
@media(max-width:767px){.wq-hero{padding:18px}.wq-chart{height:240px}.wq-metric{font-size:22px}.wq-hero-tools{float:none;margin-bottom:12px}.wq-drill-metric{text-align:left}.wq-pillar-btn{font-size:12px;padding:7px 12px}}
</style>
<div class="wq-shell">
<div class="wq-hero">
    <div class="wq-hero-tools">
        <button id="unitToggle" class="btn btn-sm" type="button">GB</button>
        <button id="contrastToggle" class="btn btn-sm" type="button"><i class="fa fa-adjust"></i></button>
        <button id="wallboardToggle" class="btn btn-sm" type="button"><i class="fa fa-television"></i></button>
    </div>
    <h2><i class="fa fa-tachometer"></i> {{ lang._('WAN Intelligence') }}</h2>
    <p>{{ lang._('Quota health, traffic trends, consumers and domain attribution in one place.') }}</p>
    <div class="wq-version" id="pluginVersion"></div>
    <div class="wq-hero-actions">
        <button type="button" class="wq-hero-btn" id="heroCurfewPlayStation" title="{{ lang._('Quick 2-hour curfew for PlayStation gaming') }}">
            <i class="fa fa-gamepad"></i> <span>{{ lang._('PlayStation Curfew') }}</span>
        </button>
        <button type="button" class="wq-hero-btn" id="heroDataSaver" title="{{ lang._('Optimize bandwidth & cap background streams') }}">
            <i class="fa fa-leaf"></i> <span>{{ lang._('Data Saver Mode') }}</span>
        </button>
    </div>
</div>

<div class="wq-pillar-nav" id="wqPillarNav">
    <button type="button" class="wq-pillar-btn active" data-pillar="analytics">
        <i class="fa fa-tachometer"></i> {{ lang._('Overview & Analytics') }}
    </button>
    <button type="button" class="wq-pillar-btn" data-pillar="access">
        <i class="fa fa-shield"></i> {{ lang._('Access & Controls') }}
        <span class="badge wq-badge-alert" id="wqPillarBlockCount" style="display:none">0</span>
    </button>
    <button type="button" class="wq-pillar-btn" data-pillar="live">
        <i class="fa fa-bolt"></i> {{ lang._('Live Network') }}
    </button>
    <button type="button" class="wq-pillar-btn" data-pillar="system">
        <i class="fa fa-sliders"></i> {{ lang._('System & Health') }}
    </button>
</div>

<div class="wq-omni-bar">
    <div class="wq-omni-dates">
        <span class="wq-omni-label"><i class="fa fa-calendar"></i> {{ lang._('Time Range') }}:</span>
        <div class="btn-group wq-range-pills" id="wqUniversalRange">
            <button type="button" class="btn btn-sm btn-default active" data-range="today">{{ lang._('Today') }}</button>
            <button type="button" class="btn btn-sm btn-default" data-range="week">{{ lang._('7 Days') }}</button>
            <button type="button" class="btn btn-sm btn-default" data-range="thirty">{{ lang._('30 Days') }}</button>
            <button type="button" class="btn btn-sm btn-default" data-range="month">{{ lang._('This Month') }}</button>
            <button type="button" class="btn btn-sm btn-default" id="wqBtnCustomDate"><i class="fa fa-calendar-check-o"></i> {{ lang._('Custom Date') }}</button>
        </div>
        <span id="wqCustomDateWrap" style="display:none;margin-left:8px">
            <input type="date" id="wqUniversalDate" class="form-control input-sm" style="display:inline-block;width:150px">
            <button type="button" id="wqApplyDate" class="btn btn-sm btn-primary">{{ lang._('Inspect') }}</button>
        </span>
    </div>
    <div class="wq-omni-search">
        <i class="fa fa-search wq-search-icon"></i>
        <input type="text" id="wqGlobalSearch" class="form-control input-sm" placeholder="{{ lang._('Instant filter devices, sites, IPs... (Press /)') }}" autocomplete="off">
        <kbd class="wq-kbd">/</kbd>
    </div>
</div>

<ul class="nav nav-tabs" data-tabs="tabs" id="maintabs">
    <li class="active" data-pillar="analytics"><a data-toggle="tab" href="#summary">{{ lang._('Summary') }}</a></li>
    <li data-pillar="analytics"><a data-toggle="tab" href="#consumers">{{ lang._('Consumers') }}</a></li>
    <li data-pillar="access"><a data-toggle="tab" href="#clients"><i class="fa fa-ban text-danger"></i> {{ lang._('Client & Service Blocks') }}</a></li>
    <li data-pillar="analytics"><a data-toggle="tab" href="#daily">{{ lang._('Daily history') }}</a></li>
    <li data-pillar="analytics"><a data-toggle="tab" href="#monthly">{{ lang._('Monthly history') }}</a></li>
    <li data-pillar="analytics"><a data-toggle="tab" href="#apps">{{ lang._('Apps') }}</a></li>
    <li data-pillar="access"><a data-toggle="tab" href="#limits">{{ lang._('Limits') }}</a></li>
    <li data-pillar="live"><a data-toggle="tab" href="#sessions">{{ lang._('Live sessions') }}</a></li>
    <li data-pillar="system"><a data-toggle="tab" href="#intelligence">{{ lang._('Intelligence') }}</a></li>
    <li data-pillar="system"><a data-toggle="tab" href="#health">{{ lang._('Data health') }}</a></li>
    <li data-pillar="system"><a data-toggle="tab" href="#settings">{{ lang._('Settings') }}</a></li>
</ul>

<div class="tab-content content-box tab-content">
    <div id="summary" class="tab-pane fade in active"><div style="padding:16px">
        <div class="wq-detail" id="summaryDetail" style="display:none"></div>
        <div class="wq-overview" id="summaryOverview"><div class="btn-group pull-right"><button id="exportSummaryCsv" class="btn btn-default" type="button"><i class="fa fa-download"></i> CSV</button><button id="exportSummaryJson" class="btn btn-default" type="button"><i class="fa fa-download"></i> JSON</button></div><div id="liveThroughput" class="wq-live"></div><div class="wq-grid" id="quotaCards"></div><div class="wq-grid"><div class="wq-card"><h3>{{ lang._('Provider quota comparison') }}</h3><div class="wq-chart"><canvas id="quotaChart"></canvas></div></div><div class="wq-card"><h3>{{ lang._('Download and upload mix') }}</h3><div class="wq-chart"><canvas id="trafficMixChart"></canvas></div></div></div><div id="summaryReport" class="wq-section wq-table-wrap"></div></div></div></div>
    <div id="consumers" class="tab-pane fade">
        <div style="padding:16px">
            <!-- A drill-down replaces the overview and offers a way back; see openDrill. -->
            <div class="wq-detail" id="consumersDetail" style="display:none"></div>
            <div class="wq-overview" id="consumersOverview">
            <div class="form-inline" style="margin-bottom:12px">
                <label for="consumerPeriod">{{ lang._('Period') }}:&nbsp;</label>
                <select id="consumerPeriod" class="form-control">
                    <option value="today">{{ lang._('Today') }}</option>
                    <option value="week">{{ lang._('Last 7 days') }}</option>
                    <option value="thirty" selected>{{ lang._('Last 30 days') }}</option>
                    <option value="month">{{ lang._('Current month') }}</option>
                </select>
                <button id="refreshConsumers" class="btn btn-primary" type="button">{{ lang._('Refresh') }}</button>
                <div class="btn-group"><button id="exportConsumersCsv" class="btn btn-default" type="button"><i class="fa fa-download"></i> CSV</button><button id="exportConsumersJson" class="btn btn-default" type="button"><i class="fa fa-download"></i> JSON</button></div>
            </div>
            <div class="wq-grid"><div class="wq-card"><h3>{{ lang._('Top LAN consumers') }}</h3><div class="wq-chart"><canvas id="hostChart"></canvas></div></div><div class="wq-card"><h3>{{ lang._('Top attributed domains') }}</h3><div class="wq-chart"><canvas id="domainChart"></canvas></div></div></div>
            <div class="wq-section wq-table-wrap"><div id="hostConsumers"></div></div><div class="wq-section wq-table-wrap"><div id="domainConsumers"></div></div>
            <div id="domainCoverage"></div>
            <h3>{{ lang._('Per-WAN attributed traffic') }}</h3><div id="wanConsumers"></div>
            <h3>{{ lang._('Device and domain drill-down') }}</h3>
            <div class="form-inline" style="margin-bottom:10px">
                <label for="drillDevice">{{ lang._('Device') }}:&nbsp;</label><select id="drillDevice" class="form-control"><option value="">All devices</option></select>
                <label for="drillDomain" style="margin-left:10px">{{ lang._('Domain') }}:&nbsp;</label><select id="drillDomain" class="form-control"><option value="">All domains</option></select>
                <button id="drillClear" class="btn btn-default" type="button" style="margin-left:10px;display:none"><i class="fa fa-times"></i> {{ lang._('Clear') }}</button>
            </div>
            <p class="wq-muted">{{ lang._('Click any device or site above to see what it exchanged traffic with.') }}</p>
            <div id="deviceDomainMatrix"></div>
            </div>
        </div>
    </div>
    <div id="clients" class="tab-pane fade"><div style="padding:16px">
        <div id="clientControlAlert"></div>
        <ul class="nav nav-pills wq-subtabs" style="margin-bottom:20px">
            <li class="active"><a href="#clientsDevicesSubtab" data-toggle="tab"><i class="fa fa-laptop"></i> {{ lang._('Client Devices') }}</a></li>
            <li><a href="#clientsServicesSubtab" data-toggle="tab"><i class="fa fa-gamepad"></i> {{ lang._('Services & Gaming (PlayStation, etc.)') }}</a></li>
        </ul>
        <div class="tab-content">
            <div id="clientsDevicesSubtab" class="tab-pane fade in active">
                <div class="wq-grid" id="clientMetricCards">
                    <div class="wq-card">
                        <h3><i class="fa fa-laptop text-primary"></i> {{ lang._('Total Discovered Clients') }}</h3>
                        <div class="wq-metric" id="metricTotalClients">0</div>
                        <div class="wq-muted">{{ lang._('Active DHCP leases and static reservations') }}</div>
                    </div>
                    <div class="wq-card">
                        <h3><i class="fa fa-ban text-danger"></i> {{ lang._('Blocked from Internet') }}</h3>
                        <div class="wq-metric text-danger" id="metricBlockedClients">0</div>
                        <div class="wq-muted">{{ lang._('In firewall table wanquota_blocked') }}</div>
                    </div>
                    <div class="wq-card">
                        <h3><i class="fa fa-check-circle text-success"></i> {{ lang._('Active / Allowed') }}</h3>
                        <div class="wq-metric text-success" id="metricAllowedClients">0</div>
                        <div class="wq-muted">{{ lang._('Unrestricted WAN access') }}</div>
                    </div>
                    <div class="wq-card">
                        <h3><i class="fa fa-pie-chart text-info"></i> {{ lang._('Blocked Devices Usage') }}</h3>
                        <div class="wq-metric" id="metricBlockedUsage">0 GB</div>
                        <div class="wq-muted">{{ lang._('Monthly WAN quota consumed') }}</div>
                    </div>
                </div>

                <div class="wq-card" style="margin-bottom:16px">
                    <div class="wq-card-head">
                        <h3><i class="fa fa-shield"></i> {{ lang._('Block Client from Internet') }}</h3>
                        <button id="btnReleaseAllClients" class="btn btn-default btn-sm" type="button"><i class="fa fa-unlock"></i> {{ lang._('Release All Blocks') }}</button>
                    </div>
                    <p class="wq-muted" style="margin:4px 0 12px 0">
                        {{ lang._('Block any device by IP address, MAC, or hostname from reaching the public internet on both WANs. Local LAN communication (Plex, NAS, Home Assistant, and firewall DNS/NTP) is completely preserved.') }}
                    </p>
                    <div class="form-inline wq-toolbar">
                        <div class="form-group">
                            <input id="manualBlockTarget" class="form-control" style="min-width:240px" placeholder="{{ lang._('IP (e.g. 192.168.1.50), MAC, or name') }}">
                        </div>
                        <div class="form-group">
                            <select id="manualBlockDuration" class="form-control">
                                <option value="0" selected>{{ lang._('Permanent (until unblocked)') }}</option>
                                <option value="1">{{ lang._('1 hour') }}</option>
                                <option value="2">{{ lang._('2 hours') }}</option>
                                <option value="6">{{ lang._('6 hours') }}</option>
                                <option value="12">{{ lang._('12 hours') }}</option>
                                <option value="24">{{ lang._('24 hours (1 day)') }}</option>
                                <option value="168">{{ lang._('7 days (1 week)') }}</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <input id="manualBlockReason" class="form-control" style="min-width:220px" placeholder="{{ lang._('Optional reason / note') }}">
                        </div>
                        <button id="btnManualBlock" class="btn btn-danger" type="button"><i class="fa fa-ban"></i> {{ lang._('Block Target') }}</button>
                    </div>
                </div>

                <div id="activeBlockedSection" class="wq-section wq-table-wrap" style="display:none;margin-bottom:24px">
                    <div class="wq-section-title">
                        <h3><i class="fa fa-ban text-danger"></i> {{ lang._('Currently Blocked Clients') }} (<span id="activeBlockedCount">0</span>)</h3>
                    </div>
                    <div id="activeBlockedTable"></div>
                </div>

                <div class="wq-section wq-table-wrap">
                    <div class="wq-section-title">
                        <h3><i class="fa fa-sitemap"></i> {{ lang._('Network Clients & WAN Access') }}</h3>
                        <div class="form-inline">
                            <div class="btn-group" data-toggle="buttons" style="margin-right:8px">
                                <label class="btn btn-default btn-sm active" id="btnFilterAll">
                                    <input type="radio" name="clientFilterRadio" checked> {{ lang._('All') }} (<span id="countFilterAll">0</span>)
                                </label>
                                <label class="btn btn-default btn-sm" id="btnFilterAllowed">
                                    <input type="radio" name="clientFilterRadio"> {{ lang._('Allowed') }} (<span id="countFilterAllowed">0</span>)
                                </label>
                                <label class="btn btn-default btn-sm" id="btnFilterBlocked">
                                    <input type="radio" name="clientFilterRadio"> {{ lang._('Blocked') }} (<span id="countFilterBlocked">0</span>)
                                </label>
                            </div>
                            <input id="clientListSearch" class="form-control input-sm" style="min-width:210px" placeholder="{{ lang._('Search clients…') }}">
                            <button id="btnRefreshClientList" class="btn btn-primary btn-sm" type="button"><i class="fa fa-refresh"></i> {{ lang._('Refresh') }}</button>
                        </div>
                    </div>
                    <div id="clientListTable"></div>
                </div>
            </div>

            <div id="clientsServicesSubtab" class="tab-pane fade">
                <div class="wq-grid" id="serviceMetricCards">
                    <div class="wq-card">
                        <h3><i class="fa fa-cubes text-primary"></i> {{ lang._('Supported Platforms') }}</h3>
                        <div class="wq-metric" id="metricTotalServices">15</div>
                        <div class="wq-muted">{{ lang._('Gaming networks, video streaming, app stores') }}</div>
                    </div>
                    <div class="wq-card">
                        <h3><i class="fa fa-ban text-danger"></i> {{ lang._('Blocked Services') }}</h3>
                        <div class="wq-metric text-danger" id="metricBlockedServices">0</div>
                        <div class="wq-muted">{{ lang._('In firewall table wanquota_blocked_services') }}</div>
                    </div>
                    <div class="wq-card">
                        <h3><i class="fa fa-check-circle text-success"></i> {{ lang._('Active / Allowed') }}</h3>
                        <div class="wq-metric text-success" id="metricAllowedServices">15</div>
                        <div class="wq-muted">{{ lang._('Unrestricted service traffic') }}</div>
                    </div>
                    <div class="wq-card">
                        <h3><i class="fa fa-globe text-info"></i> {{ lang._('Blocked Destination IPs') }}</h3>
                        <div class="wq-metric text-info" id="metricBlockedServiceIPs">0</div>
                        <div class="wq-muted">{{ lang._('Dropped on LAN before routing') }}</div>
                    </div>
                </div>

                <div class="wq-card" style="margin-bottom:16px">
                    <div class="wq-card-head">
                        <h3><i class="fa fa-gamepad"></i> {{ lang._('Quick Service Block') }}</h3>
                        <button id="btnReleaseAllServices" class="btn btn-default btn-sm" type="button"><i class="fa fa-unlock"></i> {{ lang._('Release All Service Blocks') }}</button>
                    </div>
                    <p class="wq-muted" style="margin:4px 0 12px 0">
                        {{ lang._('Block PlayStation, Xbox, Steam, Epic Games, YouTube, Netflix, or updates across all devices. Traffic to platform IP addresses is dropped before NAT and active states are severed.') }}
                    </p>
                    <div class="form-inline wq-toolbar">
                        <div class="form-group">
                            <select id="manualBlockServiceTarget" class="form-control" style="min-width:240px">
                                <option value="playstation" selected>PlayStation (PSN, Store & Games)</option>
                                <option value="xbox">Xbox (Xbox Live & Games)</option>
                                <option value="steam_downloads">Steam Downloads</option>
                                <option value="epic_games">Epic Games & Fortnite</option>
                                <option value="youtube">YouTube (Videos & Media)</option>
                                <option value="netflix">Netflix</option>
                                <option value="tiktok">TikTok</option>
                                <option value="twitch">Twitch</option>
                                <option value="disney">Disney+</option>
                                <option value="prime_video">Prime Video</option>
                                <option value="spotify">Spotify</option>
                                <option value="meta_cdn">Meta CDN (FB & IG Media)</option>
                                <option value="windows_update">Windows Update</option>
                                <option value="apple_update">Apple Software Update</option>
                                <option value="linux_update">Linux Updates</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <select id="manualBlockServiceDuration" class="form-control">
                                <option value="0" selected>{{ lang._('Permanent (until unblocked)') }}</option>
                                <option value="1">{{ lang._('1 hour') }}</option>
                                <option value="2">{{ lang._('2 hours') }}</option>
                                <option value="6">{{ lang._('6 hours') }}</option>
                                <option value="12">{{ lang._('12 hours') }}</option>
                                <option value="24">{{ lang._('24 hours (1 day)') }}</option>
                                <option value="168">{{ lang._('7 days (1 week)') }}</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <input id="manualBlockServiceReason" class="form-control" style="min-width:220px" placeholder="{{ lang._('Optional reason / note') }}">
                        </div>
                        <button id="btnManualBlockService" class="btn btn-danger" type="button"><i class="fa fa-ban"></i> {{ lang._('Block Service') }}</button>
                    </div>
                </div>

                <div id="activeBlockedServicesSection" class="wq-section wq-table-wrap" style="display:none;margin-bottom:24px">
                    <div class="wq-section-title">
                        <h3><i class="fa fa-ban text-danger"></i> {{ lang._('Currently Blocked Services') }} (<span id="activeBlockedServicesCount">0</span>)</h3>
                    </div>
                    <div id="activeBlockedServicesTable"></div>
                </div>

                <div class="wq-section">
                    <div class="wq-section-title">
                        <h3><i class="fa fa-th-large"></i> {{ lang._('Gaming & Service Catalog') }}</h3>
                        <div class="form-inline">
                            <input id="serviceSearch" class="form-control input-sm" style="min-width:220px" placeholder="{{ lang._('Filter services…') }}">
                            <button id="btnRefreshServicesList" class="btn btn-primary btn-sm" type="button"><i class="fa fa-refresh"></i> {{ lang._('Refresh') }}</button>
                        </div>
                    </div>
                    <p class="wq-muted">{{ lang._('Click "Block…" on PlayStation or any other service to immediately drop its traffic and terminate open streams.') }}</p>
                    <div class="wq-service-grid" id="servicesCardsGrid"></div>
                </div>
            </div>
        </div>
    </div></div>
    <div id="daily" class="tab-pane fade"><div style="padding:16px">
        <div class="wq-detail" id="dailyDetail" style="display:none"></div>
        <div class="wq-overview" id="dailyOverview">
            <div class="wq-card"><h3>{{ lang._('Daily traffic trend') }}</h3><div class="wq-chart"><canvas id="dailyChart"></canvas></div></div>
            <div id="dailyReport" class="wq-section wq-table-wrap"></div>
        </div>
    </div></div>
    <div id="monthly" class="tab-pane fade"><div style="padding:16px"><div class="wq-card"><h3>{{ lang._('Monthly traffic trend') }}</h3><div class="wq-chart"><canvas id="monthlyChart"></canvas></div></div><div id="monthlyReport" class="wq-section wq-table-wrap"></div></div></div>
    <div id="apps" class="tab-pane fade"><div style="padding:16px">
        <div class="wq-detail" id="appsDetail" style="display:none"></div>
        <div class="wq-overview" id="appsOverview">
        <div class="wq-grid">
          <div class="wq-card"><h3>{{ lang._('Apps breakdown') }}</h3><div class="wq-chart"><canvas id="appChart"></canvas></div></div>
          <div class="wq-card"><h3>{{ lang._('Top apps') }}</h3><div id="appShares" class="wq-shares"></div></div>
        </div>
        <div class="wq-section wq-table-wrap"><div id="appTable"></div></div>
        <div class="wq-section">
          <h3>{{ lang._('What is this domain?') }}</h3>
          <div class="wq-toolbar">
            <input id="explainInput" class="form-control" style="max-width:340px" placeholder="{{ lang._('e.g. ipv4-c001.ix.nflxvideo.net') }}">
            <button id="explainGo" class="btn btn-primary" type="button"><i class="fa fa-search"></i> {{ lang._('Identify') }}</button>
          </div>
          <div id="explainResult" class="wq-section"></div>
        </div>
        </div>
    </div></div>
    <div id="limits" class="tab-pane fade"><div style="padding:16px">
        <!--
            One pair of switches for the whole tab, deliberately outside the sub-tabs.
            There used to be a pair in each, both writing shaper_enabled and
            shaper_dry_run, so saving on one sub-tab applied that sub-tab's switch
            state to the other's limits. Saving a device limit while the device
            sub-tab's switch was unticked turned shaping off altogether: the service
            limits looked untouched but disabled, and no rules were installed.
            Per-service and per-device limits combine, so the switch that governs both
            belongs where it visibly governs both.
        -->
        <div class="wq-action-box" style="margin-bottom:14px">
          <label class="wq-switch"><input type="checkbox" id="limitEnabled"> <b>{{ lang._('Enable limits') }}</b></label>
          <label class="wq-switch" style="margin-left:18px"><input type="checkbox" id="limitDryRun"> {{ lang._('Dry run (record the plan, change nothing)') }}</label>
          <span class="wq-muted" style="margin-left:14px">{{ lang._('Applies to service and device limits together. Both kinds can be active at once.') }}</span>
        </div>
        <ul class="nav nav-pills wq-subtabs">
            <li class="active"><a href="#limitsService" data-toggle="tab">{{ lang._('By service') }}</a></li>
            <li><a href="#limitsDevice" data-toggle="tab">{{ lang._('By device') }}</a></li>
            <li><a href="#limitsAccess" data-toggle="tab">{{ lang._('Quota & access') }}</a></li>
        </ul>
        <div class="tab-content">
        <div id="limitsService" class="tab-pane fade in active">
        <div class="wq-action-box" style="margin-bottom:14px">
          <input id="limitSearch" class="form-control" style="max-width:230px" placeholder="{{ lang._('Search services…') }}">
          <span id="limitCount" class="wq-muted"></span>
          <button id="saveLimits" class="btn btn-primary" style="margin-left:auto"><i class="fa fa-check"></i> {{ lang._('Save and apply') }}</button>
        </div>
        <div id="limitStatus"></div>
        <div id="limitCards" class="wq-grid"></div>
        <p class="wq-muted">{{ lang._('A cap bounds what a player can sustain; it does not select a resolution. Coverage is partial: a device using encrypted DNS, a VPN or ECH is not matched and runs uncapped.') }}</p>
        <!--
            Discovery sits after the services themselves. Someone opening this tab is
            almost always here to set a limit on a service they already know; proposals
            are secondary, and putting them first pushed Netflix below the fold.
        -->
        <div class="wq-section">
          <div class="wq-action-box" style="margin-bottom:12px">
            <b>{{ lang._('Discovered services') }}</b>
            <span class="wq-muted">{{ lang._('Found from observed DNS answers and attributed traffic on this firewall. Accepting one adds it to the list above so it can be limited.') }}</span>
            <button id="rescanDiscovery" class="btn btn-default" style="margin-left:auto"><i class="fa fa-search"></i> {{ lang._('Look again') }}</button>
          </div>
          <div id="discoveredServices" class="wq-table-wrap"></div>
          </div>
        </div>
        <div id="limitsDevice" class="tab-pane fade">
            <div class="wq-action-box" style="margin-bottom:14px">
              <input id="deviceLimitSearch" class="form-control" style="max-width:230px" placeholder="{{ lang._('Search devices…') }}">
              <span id="deviceLimitCount" class="wq-muted"></span>
              <button id="verifyLimits" class="btn btn-default" style="margin-left:auto"><i class="fa fa-stethoscope"></i> {{ lang._('Verify') }}</button>
              <button id="saveDeviceLimits" class="btn btn-primary"><i class="fa fa-check"></i> {{ lang._('Save and apply') }}</button>
            </div>
            <div id="deviceLimitCapability"></div>
            <div id="deviceLimitStatus"></div>
            <div id="limitVerify"></div>
            <div class="wq-table-wrap"><div id="deviceLimitTable"></div></div>
            <p class="wq-muted">{{ lang._('A device limit caps the rate to and from one device. Keying it on the MAC keeps it applying after DHCP changes the address; keying it on the address alone does not. The firewall itself can never be limited.') }}</p>
        </div>
        <!--
            Quota and access are one sub-tab rather than two, because they are one
            decision made about one device: how much it may use, and whether it may
            reach the internet at all. Splitting them would mean opening two pages to
            answer "what is this device allowed to do".

            The enforcement switches are deliberately NOT repeated here. They live in
            Settings, and a second copy that could disagree with the first is the
            mistake the Limits tab already made once with the shaper switches.
        -->
        <div id="limitsAccess" class="tab-pane fade">
            <div class="wq-action-box" style="margin-bottom:14px">
              <input id="accessSearch" class="form-control" style="max-width:230px" placeholder="{{ lang._('Search devices…') }}">
              <span id="accessCount" class="wq-muted"></span>
              <button id="unblockAll" class="btn btn-default" style="margin-left:auto"><i class="fa fa-unlock"></i> {{ lang._('Release every block') }}</button>
              <button id="saveAccess" class="btn btn-primary"><i class="fa fa-check"></i> {{ lang._('Save and apply') }}</button>
            </div>
            <div id="accessState"></div>
            <div id="accessStatus"></div>
            <div class="wq-table-wrap"><div id="accessTable"></div></div>
            <p class="wq-muted">{{ lang._('A quota is a calendar-month allowance: a device\'s traffic is split across both links by the load balancer, so there is no single billing cycle it belongs to. A block stops internet access and leaves LAN traffic alone — DNS and NTP served by this firewall keep working, so a blocked device is not left with a broken clock as well. The firewall itself, devices marked excluded, and members of a protected infrastructure group can never be blocked.') }}</p>
        </div>
        </div>
    </div></div>
    <div id="sessions" class="tab-pane fade"><div style="padding:16px">
        <div class="wq-toolbar" style="margin-bottom:12px">
          <button id="refreshSessions" class="btn btn-primary" type="button"><i class="fa fa-refresh"></i> {{ lang._('Refresh') }}</button>
          <input id="sessionSearch" class="form-control" placeholder="{{ lang._('Filter device, destination or service') }}">
          <span id="sessionSummary" class="wq-muted"></span>
        </div>
        <label class="wq-switch" style="margin-bottom:10px"><input type="checkbox" id="sessionAuto" checked> {{ lang._('Refresh every 5 seconds') }}</label>
        <div id="sessionCapBox"></div>
        <!--
            Overview and detail are separate views rather than one filtered list.
            Filtering in place left the reader scrolling to find what changed and gave
            them nothing to come back from; a device is a place you go to and return
            from, so it gets a view and a back button.
        -->
        <div class="wq-overview" id="sessionOverview">
        <div class="wq-section wq-table-wrap"><h3>{{ lang._('Devices by live usage') }}</h3><div id="sessionDevices"></div></div>
        <div class="wq-grid"><div class="wq-card"><h3>{{ lang._('Live rate per device') }}</h3><div class="wq-chart-sm"><canvas id="sessionChart"></canvas></div></div></div>
        <div class="wq-section wq-table-wrap"><h3>{{ lang._('Open sessions') }}</h3><div id="sessionTable"></div></div>
        </div>
        <div class="wq-detail" id="sessionDetail" style="display:none">
        <div class="wq-drill-head">
          <div>
            <button id="sessionBack" class="btn btn-default" type="button"><i class="fa fa-arrow-left"></i> {{ lang._('All devices') }}</button>
            <div id="sessionDetailTitle" style="margin-top:8px"></div>
          </div>
          <div id="sessionDetailMetrics" class="wq-drill-metric"></div>
        </div>
        <div class="wq-section wq-table-wrap"><h3>{{ lang._('Open sessions on this device') }}</h3><div id="sessionDetailTable"></div></div>
        </div>
    </div></div>
    <div id="intelligence" class="tab-pane fade"><div style="padding:16px"><div class="wq-detail" id="intelligenceDetail" style="display:none"></div><div class="wq-overview" id="intelligenceOverview"><div class="wq-toolbar"><label>Period</label><select id="intelligencePeriod" class="form-control"><option value="today">Today</option><option value="week">7 days</option><option value="thirty" selected>30 days</option><option value="month">Current month</option></select><input id="intelligenceSearch" class="form-control" placeholder="Filter groups, categories or anomalies"><button id="refreshIntelligence" class="btn btn-primary" type="button">Refresh</button></div><div id="intelligenceCards" class="wq-grid"></div><div class="wq-action-box wq-toolbar"><b>Temporary guardrail override</b><select id="overrideProvider" class="form-control"></select><select id="overrideMode" class="form-control"><option value="observe">Observe</option><option value="deprioritize">Deprioritize</option><option value="failover">Fail over</option><option value="cutoff">Cut off</option></select><select id="overrideHours" class="form-control"><option value="1">1 hour</option><option value="6">6 hours</option><option value="24" selected>24 hours</option><option value="168">7 days</option></select><button id="applyOverride" class="btn btn-warning" type="button">Apply override</button><span id="overrideStatus" class="wq-muted">Overrides remain advisory while enforcement is disabled or dry-run.</span></div><div class="wq-grid"><div class="wq-card"><h3>{{ lang._('Device-group usage and budgets') }}</h3><div class="wq-chart"><canvas id="groupChart"></canvas></div></div><div class="wq-card"><h3>{{ lang._('App categories breakdown') }}</h3><div class="wq-chart"><canvas id="categoryChart"></canvas></div><div id="categoryShares" class="wq-shares"></div></div><div class="wq-card"><h3>{{ lang._('Traffic versus provider quality') }}</h3><div class="wq-chart"><canvas id="qualityChart"></canvas></div></div><div class="wq-card"><h3>{{ lang._('Cycle history') }}</h3><div class="wq-chart"><canvas id="cycleChart"></canvas></div></div></div><div class="wq-section" id="balanceSection"><h3>{{ lang._('Renewal-aware WAN balance') }}</h3><p class="wq-muted">{{ lang._('The guardrails answer "this link is running out". This answers the opposite question: "this link\'s allowance is about to expire unspent". The provider with the most remaining allowance per day left before its renewal gets the largest share of new connections, so allowance is spent rather than lost. In drain mode it goes further and concentrates everything onto one link when sharing would waste the difference. force-down is never touched, so a demoted provider stays live failover — taking a link out of service remains the guardrails\' decision.') }}</p><div class="wq-action-box wq-toolbar"><label class="wq-switch"><input type="checkbox" id="balanceEnabled"> <b>{{ lang._('Enable automatic balancing') }}</b></label><label class="wq-switch"><input type="checkbox" id="balanceDryRun"> {{ lang._('Dry run (record the plan, change nothing)') }}</label><label>{{ lang._('Group') }}</label><select id="balanceGroup" class="form-control"></select><label>{{ lang._('Mode') }}</label><select id="balanceMode" class="form-control"><option value="weights">{{ lang._('Share by weight') }}</option><option value="drain">{{ lang._('Share, and concentrate when sharing would waste') }}</option></select><label>{{ lang._('Top weight') }}</label><select id="balanceMaxWeight" class="form-control"><option value="2">2</option><option value="3">3</option><option value="4">4</option><option value="5">5</option><option value="6">6</option><option value="8">8</option><option value="10" selected>10</option></select><button id="saveBalance" class="btn btn-primary" type="button">{{ lang._('Save') }}</button><button id="applyBalance" class="btn btn-warning" type="button">{{ lang._('Apply now') }}</button><button id="revertBalance" class="btn btn-default" type="button">{{ lang._('Revert weights') }}</button></div><div id="balanceStatus"></div><div class="wq-table-wrap"><div id="balanceTable"></div></div></div><div id="intelligenceDetails" class="wq-section wq-table-wrap"></div></div></div></div>
    <div id="health" class="tab-pane fade"><div id="healthReport" style="padding:16px"></div></div>
    <div id="settings" class="tab-pane fade"><div style="padding:16px">
        <ol class="wq-steps" id="wizardSteps">
            <li data-step="0" class="active"><span>1</span> {{ lang._('Getting started') }}</li>
            <li data-step="1"><span>2</span> {{ lang._('WAN providers') }}</li>
            <li data-step="2"><span>3</span> {{ lang._('Reporting') }}</li>
            <li data-step="3"><span>4</span> {{ lang._('Alerts and delivery') }}</li>
            <li data-step="4"><span>5</span> {{ lang._('Intelligence and devices') }}</li>
            <li data-step="5"><span>6</span> {{ lang._('Enforcement and limits') }}</li>
        </ol>
        <!--
          Each step is a real <form> whose id is the mapper key plus a suffix.
          mapDataToFormUI iterates <form> elements and matches on the id up to the
          first hyphen, so a wrapper div is invisible to it: naming the steps
          frm_wanquota_settings-<step> is what makes one endpoint populate all six.
          The wrapper keeps its id because saveFormToEndpoint collects fields by
          descendant selector, so saving still gathers every step at once.
        -->
        <div id="frm_wanquota_settings">
            <div class="wq-step" data-step="0">
                <div class="wq-card"><h3>{{ lang._('Getting started') }}</h3>
                <p class="wq-muted">{{ lang._('What the plugin collects at all. Start here.') }}</p>
                {{ partial("layout_partials/base_form", ['fields':wizardBasics,'id':'frm_wanquota_settings-basics']) }}</div>
            </div>
            <div class="wq-step" data-step="1" style="display:none">
                <div class="wq-card"><h3>{{ lang._('WAN providers') }}</h3>
                <p class="wq-muted">{{ lang._('One entry per internet connection, with its allowance and billing day. Providers 3 and 4 are off by default.') }}</p>
                {{ partial("layout_partials/base_form", ['fields':wizardProviders,'id':'frm_wanquota_settings-providers']) }}</div>
            </div>
            <div class="wq-step" data-step="2" style="display:none">
                <div class="wq-card"><h3>{{ lang._('Reporting') }}</h3>
                <p class="wq-muted">{{ lang._('How much detail the reports show, and how long observations are kept.') }}</p>
                {{ partial("layout_partials/base_form", ['fields':wizardReporting,'id':'frm_wanquota_settings-reporting']) }}</div>
            </div>
            <div class="wq-step" data-step="3" style="display:none">
                <div class="wq-card"><h3>{{ lang._('Alerts and delivery') }}</h3>
                <p class="wq-muted">{{ lang._('When to warn, and where to send it. Webhooks are HTTPS only; SMTP uses STARTTLS.') }}</p>
                {{ partial("layout_partials/base_form", ['fields':wizardAlerts,'id':'frm_wanquota_settings-alerts']) }}</div>
            </div>
            <div class="wq-step" data-step="4" style="display:none">
                <div class="wq-card"><h3>{{ lang._('Intelligence and devices') }}</h3>
                <p class="wq-muted">{{ lang._('Forecasts, anomaly detection, and per-device grouping. A per-device policy may key on address, MAC or DHCP hostname; MAC survives a DHCP change.') }}</p>
                {{ partial("layout_partials/base_form", ['fields':wizardIntelligence,'id':'frm_wanquota_settings-intelligence']) }}</div>
            </div>
            <div class="wq-step" data-step="5" style="display:none">
                <div class="wq-card"><h3>{{ lang._('Enforcement and limits') }}</h3>
                <div class="alert alert-warning">{{ lang._('These are the only settings that change how traffic flows. Every one defaults to off, and to dry-run when first enabled. Per-service rates are set in the Limits tab.') }}</div>
                {{ partial("layout_partials/base_form", ['fields':wizardEnforcement,'id':'frm_wanquota_settings-enforcement']) }}</div>
            </div>
        </div>
        <div class="wq-toolbar" style="margin-top:14px">
            <button class="btn btn-default" id="wizardBack" type="button"><i class="fa fa-arrow-left"></i> {{ lang._('Back') }}</button>
            <button class="btn btn-default" id="wizardNext" type="button">{{ lang._('Next') }} <i class="fa fa-arrow-right"></i></button>
            <button class="btn btn-primary" id="saveAct" type="button" style="margin-left:auto"><b>{{ lang._('Save') }}</b> <i id="saveAct_progress"></i></button>
        </div>
        <p class="wq-muted">{{ lang._('Save applies every step, not just the one on screen.') }}</p>
    </div></div>
</div>

<div class="modal fade" id="modalBlockClient" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                <h4 class="modal-title"><i class="fa fa-ban text-danger"></i> {{ lang._('Block Client from Internet') }}</h4>
            </div>
            <div class="modal-body">
                <p>{{ lang._('You are about to block this device from accessing the internet on all WAN gateways:') }}</p>
                <div class="well well-sm">
                    <b id="modalBlockClientName"></b><br>
                    <small id="modalBlockClientDetail" class="wq-muted"></small>
                </div>
                <div class="form-group">
                    <label for="modalBlockDuration">{{ lang._('Block Duration') }}</label>
                    <select id="modalBlockDuration" class="form-control">
                        <option value="0" selected>{{ lang._('Permanent (until unblocked)') }}</option>
                        <option value="1">{{ lang._('1 hour') }}</option>
                        <option value="2">{{ lang._('2 hours') }}</option>
                        <option value="6">{{ lang._('6 hours') }}</option>
                        <option value="12">{{ lang._('12 hours') }}</option>
                        <option value="24">{{ lang._('24 hours (1 day)') }}</option>
                        <option value="168">{{ lang._('7 days (1 week)') }}</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="modalBlockReason">{{ lang._('Reason / Notes (optional)') }}</label>
                    <input type="text" id="modalBlockReason" class="form-control" maxlength="200" placeholder="{{ lang._('e.g. Parental control, quota exhausted, testing') }}">
                </div>
                <input type="hidden" id="modalBlockTargetDevice" value="">
                <p class="wq-muted"><small>{{ lang._('Local LAN traffic (Plex, NAS, Home Assistant, and router DNS/NTP) remains functional.') }}</small></p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" data-dismiss="modal">{{ lang._('Cancel') }}</button>
                <button type="button" class="btn btn-danger" id="btnModalConfirmBlock"><i class="fa fa-ban"></i> {{ lang._('Block Client Now') }}</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="modalBlockService" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                <h4 class="modal-title"><i class="fa fa-ban text-danger"></i> {{ lang._('Block Service from Internet') }}</h4>
            </div>
            <div class="modal-body">
                <p>{{ lang._('You are about to block this platform from accessing the internet across all WAN connections:') }}</p>
                <div class="well well-sm">
                    <b id="modalBlockServiceName" style="font-size:16px"></b><br>
                    <small id="modalBlockServiceDetail" class="wq-muted"></small>
                </div>
                <div class="form-group">
                    <label for="modalBlockServiceDuration">{{ lang._('Block Duration') }}</label>
                    <select id="modalBlockServiceDuration" class="form-control">
                        <option value="0" selected>{{ lang._('Permanent (until unblocked)') }}</option>
                        <option value="1">{{ lang._('1 hour') }}</option>
                        <option value="2">{{ lang._('2 hours') }}</option>
                        <option value="6">{{ lang._('6 hours') }}</option>
                        <option value="12">{{ lang._('12 hours') }}</option>
                        <option value="24">{{ lang._('24 hours (1 day)') }}</option>
                        <option value="168">{{ lang._('7 days (1 week)') }}</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="modalBlockServiceReason">{{ lang._('Reason / Notes (optional)') }}</label>
                    <input type="text" id="modalBlockServiceReason" class="form-control" maxlength="200" placeholder="{{ lang._('e.g. Bedtime limit, exam week, bandwidth conservation') }}">
                </div>
                <input type="hidden" id="modalBlockTargetService" value="">
                <div class="alert alert-warning" style="margin-bottom:0">
                    <i class="fa fa-info-circle"></i> {{ lang._('Drops all packets to service destination IPs in pf table wanquota_blocked_services on both ETISALAT and MOBINIL. Existing connections are immediately terminated.') }}
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" data-dismiss="modal">{{ lang._('Cancel') }}</button>
                <button type="button" class="btn btn-danger" id="btnModalConfirmBlockService"><i class="fa fa-ban"></i> {{ lang._('Block Service Now') }}</button>
            </div>
        </div>
    </div>
</div>
</div>

<script>
let wqUnit='GB';
function gb(value) { const divisor=wqUnit==='MB'?1000000:1000000000; return (Number(value || 0) / divisor).toFixed(wqUnit==='MB'?1:3) + ' ' + wqUnit; }
function esc(value) { return $('<div>').text(value ?? '').html(); }
const wqCharts = {};
const wqColors = ['#3b82f6','#06b6d4','#10b981','#f59e0b','#8b5cf6','#ef4444','#64748b'];
function makeChart(id, config) { if (wqCharts[id]) wqCharts[id].destroy(); const canvas=document.getElementById(id); if(canvas) wqCharts[id]=new Chart(canvas,config); }
function chartOptions(horizontal=false) { return {responsive:true,maintainAspectRatio:false,indexAxis:horizontal?'y':'x',plugins:{legend:{display:true,position:'bottom'}},scales:{x:{beginAtZero:true,grid:{color:'rgba(128,128,128,.12)'}},y:{beginAtZero:true,grid:{color:'rgba(128,128,128,.12)'}}}}; }
/*
 * A bit rate at whatever scale it is, so a quiet link is not shown as 0.00 Mbit/s.
 *
 * Named bitRate, not rate: the live sessions table already defines rate(bytes, seconds),
 * and the later declaration wins. Calling that one with a single argument returns null,
 * so the per-WAN cards rendered with empty numbers and the feature looked broken while
 * every layer beneath it was correct.
 */
function bitRate(bps) {
    const value = Number(bps) || 0;
    if (value >= 1e9) return (value / 1e9).toFixed(2) + ' Gbit/s';
    if (value >= 1e6) return (value / 1e6).toFixed(2) + ' Mbit/s';
    if (value >= 1e3) return (value / 1e3).toFixed(1) + ' kbit/s';
    return value + ' bit/s';
}
/*
 * Live throughput per WAN, polled while the Summary tab is visible.
 *
 * The quota cards answer "how much this cycle" and cannot answer "what is moving now",
 * because vnStat and the flow database both aggregate after the fact. This reads the
 * interface counters, so the direction split is exact — unlike the per-WAN attribution
 * report, which explicitly cannot split direction. Polling stops when the tab is not
 * visible: each call samples for a second on the firewall.
 */
let livePoll = null;
function renderLiveThroughput(data) {
    if (data.status !== 'ok' || !(data.wans || []).length) {
        $('#liveThroughput').empty();
        return;
    }
    let html = '<div class="wq-live-row">';
    for (const wan of data.wans) {
        if (!wan.available) {
            html += '<div class="wq-live-card"><div class="wq-live-name">' + esc(wan.name)
                 +  '</div><div class="wq-muted">' + esc(wan.reason || 'unavailable')
                 +  '</div></div>';
            continue;
        }
        html += '<div class="wq-live-card">'
             +  '<div class="wq-live-name"><span class="wq-pulse-dot"></span>' + esc(wan.name)
             +  ' <small class="wq-muted">' + esc(wan.interface) + '</small></div>'
             +  '<div class="wq-live-pair">'
             +  '<span class="wq-live-down" title="' + esc('Download') + '">&#9660; '
             +  esc(bitRate(wan.download_bps)) + '</span>'
             +  '<span class="wq-live-up" title="' + esc('Upload') + '">&#9650; '
             +  esc(bitRate(wan.upload_bps)) + '</span>'
             +  '</div></div>';
    }
    html += '</div>';
    $('#liveThroughput').html(html);
}
function pollThroughput() {
    ajaxCall('/api/wanquota/report/throughput', {}, renderLiveThroughput);
}
function startThroughput() {
    if (livePoll) return;
    pollThroughput();
    livePoll = setInterval(function() {
        // Stop polling if the tab is hidden: the sample costs a second on the firewall.
        if (!$('#summary').hasClass('active')) { stopThroughput(); return; }
        pollThroughput();
    }, 4000);
}
function stopThroughput() {
    if (livePoll) { clearInterval(livePoll); livePoll = null; }
}
/* The traffic this cycle that vnStat actually recorded, which the baseline sits
 * beside rather than inside. Both the preview and the save derive from it. */
function measuredThisCycle(p) { return (Number(p.rx || 0) + Number(p.tx || 0)) / 1e9; }
function providerBySlot(slot) {
    return ((currentSummaryData || {}).providers || []).find(p => Number(p.slot) === Number(slot));
}
/*
 * A person reads two numbers off an ISP portal: what the plan allows, and what
 * is left. The report needs a third, the baseline standing for the days vnStat
 * never saw, and nobody thinks in those. So the card asks for the two that exist
 * and derives the third, showing its work before anything is saved.
 */
function quotaEditor(p) {
    return `<div class="wq-quota-edit" id="quotaEdit${p.slot}" style="display:none">
        <div class="wq-quota-field">
            <label>{{ lang._("Plan allowance per cycle (GB)") }}</label>
            <input type="number" class="form-control wq-quota-input" data-slot="${p.slot}"
                   id="quotaAllowance${p.slot}" min="1" max="100000" step="1" value="${Number(p.quota_gb)}">
        </div>
        <div class="wq-quota-field">
            <label>{{ lang._("Your ISP says this much is left (GB)") }}</label>
            <input type="number" class="form-control wq-quota-input" data-slot="${p.slot}"
                   id="quotaLeft${p.slot}" min="0" step="0.01" value="${(Number(p.remaining) / 1e9).toFixed(2)}">
        </div>
        <div class="wq-quota-preview" id="quotaPreview${p.slot}"></div>
        <button type="button" class="btn btn-primary btn-sm wq-quota-save" data-slot="${p.slot}">{{ lang._("Save") }}</button>
        <button type="button" class="btn btn-default btn-sm wq-quota-cancel" data-slot="${p.slot}">{{ lang._("Cancel") }}</button>
        <span class="wq-muted" id="quotaStatus${p.slot}"></span>
        ${topupEditor(p)}
    </div>`;
}
/* Extra quota bought on top of the plan for the current cycle only. Stored
 * apart from the plan allowance and stamped with the cycle start, so it lapses
 * by itself at renewal instead of needing someone to put the allowance back. */
function topupGb(p) { return Number(p.topup || 0) / 1e9; }
function topupEditor(p) {
    const current = topupGb(p);
    return `<div class="wq-quota-topup" style="margin-top:12px;padding-top:10px;border-top:1px solid rgba(148,163,184,.22)">
        <div class="wq-quota-field">
            <label>{{ lang._("Add extra quota to this cycle (GB)") }}</label>
            <input type="number" class="form-control" id="topupAdd${p.slot}" min="1" max="100000" step="1" placeholder="30">
        </div>
        <div class="wq-muted" style="margin:4px 0 6px">${current > 0
            ? '{{ lang._("Current top-up") }}: <b>+' + current.toFixed(0) + ' GB</b> {{ lang._("until") }} ' + esc(p.end)
            : '{{ lang._("No top-up this cycle. It expires automatically on") }} ' + esc(p.end) + '.'}</div>
        <button type="button" class="btn btn-success btn-sm wq-topup-add" data-slot="${p.slot}">{{ lang._("Add top-up") }}</button>
        ${current > 0 ? `<button type="button" class="btn btn-default btn-sm wq-topup-clear" data-slot="${p.slot}">{{ lang._("Remove top-up") }}</button>` : ''}
        <span class="wq-muted" id="topupStatus${p.slot}"></span>
    </div>`;
}
function saveTopup(slot, totalGb) {
    const p = providerBySlot(slot);
    if (!p) return;
    const status = $('#topupStatus' + slot);
    const fields = {};
    fields['provider' + slot + '_topup_gb'] = String(Math.max(0, Math.round(totalGb)));
    fields['provider' + slot + '_topup_cycle'] = totalGb > 0 ? p.start : '';
    $('.wq-topup-add[data-slot="' + slot + '"], .wq-topup-clear[data-slot="' + slot + '"]').prop('disabled', true);
    status.text('{{ lang._("Saving...") }}');
    ajaxCall('/api/wanquota/settings/set', {wanquota: {general: fields}}, function(result) {
        $('.wq-topup-add[data-slot="' + slot + '"], .wq-topup-clear[data-slot="' + slot + '"]').prop('disabled', false);
        if (!result || result.result !== 'saved') {
            const problems = Object.values((result || {}).validations || {});
            status.html('<span class="wq-quota-warn">'
                + esc(problems.length ? problems.join(' ') : '{{ lang._("Save failed") }}') + '</span>');
            return;
        }
        refreshReports();
    });
}
function renderQuotaPreview(slot) {
    const p = providerBySlot(slot);
    const target = $('#quotaPreview' + slot);
    if (!p || !target.length) return;
    const allowance = Number($('#quotaAllowance' + slot).val());
    const left = Number($('#quotaLeft' + slot).val());
    if (!isFinite(allowance) || allowance < 1 || !isFinite(left) || left < 0) {
        target.html('<span class="wq-quota-warn">{{ lang._("Enter an allowance of at least 1 GB and a remaining figure.") }}</span>');
        return;
    }
    const measured = measuredThisCycle(p);
    const raw = allowance + topupGb(p) - left - measured;
    const baseline = Math.max(0, Math.round(raw));
    let html = '{{ lang._("Measured here since") }} ' + esc(p.first_seen || p.start) + ': <b>'
             + measured.toFixed(2) + ' GB</b>. {{ lang._("Baseline for the days before that") }}: <b>'
             + baseline + ' GB</b>.';
    if (raw < -0.5) {
        // Left plus measured already exceeds the allowance, so no baseline can
        // reconcile them. Say which number has to move rather than silently
        // clamping to zero and reporting a total nobody can account for.
        html += '<span class="wq-quota-warn">' + left.toFixed(2) + ' GB left plus '
             +  measured.toFixed(2) + ' GB measured is ' + Math.abs(raw).toFixed(2)
             +  ' GB past an allowance of ' + (allowance + topupGb(p))
             +  ' GB. {{ lang._("Saving records a zero baseline; check the allowance.") }}</span>';
    }
    target.html(html);
}
function saveQuota(slot) {
    const p = providerBySlot(slot);
    if (!p) return;
    const allowance = Math.round(Number($('#quotaAllowance' + slot).val()));
    const left = Number($('#quotaLeft' + slot).val());
    const status = $('#quotaStatus' + slot);
    if (!(allowance >= 1) || !(left >= 0)) {
        status.html('<span class="wq-quota-warn">{{ lang._("Both figures are needed.") }}</span>');
        return;
    }
    const fields = {};
    fields['provider' + slot + '_quota_gb'] = String(allowance);
    // The ISP's "left" figure already includes any top-up bought this cycle.
    fields['provider' + slot + '_baseline_gb'] = String(Math.max(0, Math.round(allowance + topupGb(p) - left - measuredThisCycle(p))));
    // A baseline only counts for the cycle it was taken from, so it is stamped
    // with this provider's cycle start rather than left for the reader to match.
    fields['provider' + slot + '_baseline_cycle'] = p.start;
    const button = $('.wq-quota-save[data-slot="' + slot + '"]').prop('disabled', true);
    status.text('{{ lang._("Saving...") }}');
    ajaxCall('/api/wanquota/settings/set', {wanquota: {general: fields}}, function(result) {
        button.prop('disabled', false);
        if (!result || result.result !== 'saved') {
            const problems = Object.values((result || {}).validations || {});
            status.html('<span class="wq-quota-warn">'
                + esc(problems.length ? problems.join(' ') : '{{ lang._("Save failed") }}') + '</span>');
            return;
        }
        // Re-reading beats patching the card in place: the report recomputes the
        // rate, the projection and the health wording from the new baseline.
        refreshReports();
    });
}
/*
 * With one WAN a total is the card again. With several it is the only figure that
 * answers "how much have we got left" without the reader adding up cards.
 */
function quotaTotalCard(providers) {
    if (providers.length < 2) return '';
    const total = key => providers.reduce((sum, p) => sum + Number(p[key] || 0), 0);
    const remaining = total('remaining'), quota = total('quota'), used = total('used');
    const pct = quota ? Math.min(100, used / quota * 100) : 0;
    const color = pct >= 90 ? '#ef4444' : pct >= 75 ? '#f59e0b' : '#3b82f6';
    const circ = 2 * Math.PI * 46;
    const dashOffset = (circ * (1 - (pct / 100))).toFixed(2);
    const aligned = new Set(providers.map(p => p.start)).size === 1;
    const note = aligned
        ? '{{ lang._("All cycles cover the same period.") }}'
        : '{{ lang._("These cycles start on different days, so this is what is left right now rather than one shared period.") }}';
    const badgeClass = pct >= 90 ? 'wq-status-badge-danger' : (pct >= 75 ? 'wq-status-badge-warning' : 'wq-status-badge-safe');
    const badgeText = pct >= 90 ? 'Critical' : (pct >= 75 ? 'Watch' : 'On Track');

    return `<div class="wq-card wq-total-card wq-quota-apple-card">
        <div class="wq-card-head">
            <div>
                <div class="wq-muted">{{ lang._("All providers") }} · ${providers.length} {{ lang._("WANs active") }}</div>
                <h3 style="margin:2px 0 0">{{ lang._("Combined Network Quota") }}</h3>
            </div>
            <span class="wq-status-badge ${badgeClass}"><i class="fa fa-circle"></i> ${badgeText} · ${pct.toFixed(1)}%</span>
        </div>
        <div class="wq-ring-layout">
            <div class="wq-ring-container">
                <svg class="wq-ring-svg" viewBox="0 0 110 110">
                    <circle class="wq-ring-bg" cx="55" cy="55" r="46"></circle>
                    <circle class="wq-ring-meter" cx="55" cy="55" r="46" style="stroke-dasharray:${circ.toFixed(2)};stroke-dashoffset:${dashOffset};stroke:${color}"></circle>
                </svg>
                <div class="wq-ring-content">
                    <div class="wq-ring-pct">${pct.toFixed(0)}%</div>
                    <div class="wq-ring-label">USED</div>
                </div>
            </div>
            <div class="wq-ring-stats">
                <div class="wq-metric-sm"><b>${gb(remaining)}</b> <span class="wq-muted" style="font-size:13px;font-weight:normal">remaining</span></div>
                <div class="wq-total-split" style="margin-top:6px">
                    <div class="wq-total-part">{{ lang._("Used") }}<b>${gb(used)}</b></div>
                    <div class="wq-total-part">{{ lang._("Combined Allowance") }}<b>${gb(quota)}</b></div>
                    <div class="wq-total-part">{{ lang._("Free") }}<b>${(100 - pct).toFixed(1)}%</b></div>
                </div>
                <div class="wq-muted" style="margin-top:8px">${note}</div>
            </div>
        </div>
        <div class="wq-progress" style="margin-top:12px"><span style="width:${pct}%;background:${color}"></span></div>
    </div>`;
}
function quotaCards(data) {
    const providers = data.providers || [];
    return quotaTotalCard(providers) + providers.map((p, i) => {
        const pct = Math.min(100, Number(p.percent || 0));
        const color = pct >= 90 ? '#ef4444' : pct >= 75 ? '#f59e0b' : (i === 0 ? '#3b82f6' : '#10b981');
        const circ = 2 * Math.PI * 46;
        const dashOffset = (circ * (1 - (pct / 100))).toFixed(2);
        const badgeClass = pct >= 90 ? 'wq-status-badge-danger' : (pct >= 75 ? 'wq-status-badge-warning' : 'wq-status-badge-safe');
        const badgeText = pct >= 90 ? 'Critical' : (pct >= 75 ? 'Watch' : 'On Track');

        return `<div class="wq-card wq-quota-apple-card">
            <div class="wq-card-head">
                <div>
                    <div class="wq-muted">${esc(p.logical_interface)} → ${esc(p.interface)}</div>
                    <h3 style="margin:2px 0 0"><a href="#" class="wq-drill" data-drill="provider" data-value='${esc(p.name)}' title="Show which devices use this WAN most">${esc(p.name)}</a></h3>
                </div>
                <div style="display:flex;align-items:center;gap:6px">
                    <span class="wq-status-badge ${badgeClass}"><i class="fa fa-circle"></i> ${badgeText}</span>
                    <button type="button" class="wq-kebab" data-slot="${esc(p.slot)}" aria-expanded="false"
                            title="{{ lang._("Adjust allowance and remaining") }}">&#8942;</button>
                </div>
            </div>
            <div class="wq-ring-layout">
                <div class="wq-ring-container">
                    <svg class="wq-ring-svg" viewBox="0 0 110 110">
                        <circle class="wq-ring-bg" cx="55" cy="55" r="46"></circle>
                        <circle class="wq-ring-meter" cx="55" cy="55" r="46" style="stroke-dasharray:${circ.toFixed(2)};stroke-dashoffset:${dashOffset};stroke:${color}"></circle>
                    </svg>
                    <div class="wq-ring-content">
                        <div class="wq-ring-pct">${pct.toFixed(0)}%</div>
                        <div class="wq-ring-label">USED</div>
                    </div>
                </div>
                <div class="wq-ring-stats">
                    <div class="wq-metric-sm"><b>${gb(p.remaining)}</b> <span class="wq-muted" style="font-size:12px;font-weight:normal">left</span></div>
                    <div class="wq-total-part" style="margin-top:2px">{{ lang._("Allowance") }}: <b>${gb(p.quota)}</b>${Number(p.topup||0) > 0 ? ` <span class="wq-muted" title="{{ lang._("Extra quota for this cycle only") }}">(+${gb(p.topup)} {{ lang._("top-up") }})</span>` : ''}</div>
                    <div class="wq-total-part">{{ lang._("Daily budget") }}: <b>${gb(p.daily_budget)}/day</b></div>
                    <div class="wq-muted" style="margin-top:4px"><i class="fa fa-clock-o"></i> ${esc(p.days_left)} days left</div>
                </div>
            </div>
            <div class="wq-progress" style="margin-top:10px"><span style="width:${pct}%;background:${color}"></span></div>
            ${quotaEditor(p)}
        </div>`;
    }).join('');
}
function renderPluginVersion(data){const v=data&&data.plugin_version;$('#pluginVersion').text(v?('os-wanquota '+v):'');}
function renderSummaryCharts(data){renderPluginVersion(data);const p=data.providers||[];$('#quotaCards').html(quotaCards(data));makeChart('quotaChart',{type:'bar',data:{labels:p.map(x=>x.name),datasets:[{label:'Used GB',data:p.map(x=>x.used/1e9),backgroundColor:wqColors},{label:'Remaining GB',data:p.map(x=>x.remaining/1e9),backgroundColor:'rgba(128,128,128,.25)'}]},options:chartOptions(false)});makeChart('trafficMixChart',{type:'doughnut',data:{labels:p.flatMap(x=>[x.name+' download',x.name+' upload']),datasets:[{data:p.flatMap(x=>[x.rx/1e9,x.tx/1e9]),backgroundColor:p.flatMap((x,i)=>[wqColors[i%wqColors.length],wqColors[(i+3)%wqColors.length]])}]},options:{responsive:true,maintainAspectRatio:false,cutout:'62%',plugins:{legend:{position:'bottom'}}}});}
function renderConsumerCharts(data){const hosts=(data.hosts||[]).slice(0,10),domains=(data.domains||[]).slice(0,10),hostOptions=chartOptions(true),domainOptions=chartOptions(true);hostOptions.onClick=(event,elements)=>{if(elements.length)drillTo('device',hosts[elements[0].index].ip);};domainOptions.onClick=(event,elements)=>{if(elements.length)drillTo('domain',domains[elements[0].index].domain);};makeChart('hostChart',{type:'bar',data:{labels:hosts.map(x=>x.name),datasets:[{label:'Download GB',data:hosts.map(x=>x.download/1e9),backgroundColor:'#3b82f6'},{label:'Upload GB',data:hosts.map(x=>x.upload/1e9),backgroundColor:'#06b6d4'}]},options:hostOptions});makeChart('domainChart',{type:'bar',data:{labels:domains.map(x=>x.domain),datasets:[{label:'Attributed GB',data:domains.map(x=>x.total/1e9),backgroundColor:'#8b5cf6'}]},options:domainOptions});}
function renderHistoryChart(id,data){const dates=[...new Set((data.providers||[]).flatMap(p=>p.rows.map(r=>r.date)))].sort();makeChart(id,{type:'line',data:{labels:dates,datasets:(data.providers||[]).map((p,i)=>({label:p.name+' total GB',data:dates.map(d=>{const r=p.rows.find(x=>x.date===d);return r?r.total/1e9:null}),borderColor:wqColors[i%wqColors.length],backgroundColor:wqColors[i%wqColors.length]+'33',fill:true,tension:.3,pointRadius:2}))},options:chartOptions(false)});}
function downloadReport(filename, content, type) {
    const link = document.createElement('a');
    link.href = URL.createObjectURL(new Blob([content], {type: type}));
    link.download = filename;
    document.body.appendChild(link); link.click(); link.remove();
    setTimeout(() => URL.revokeObjectURL(link.href), 1000);
}
function csvCell(value) { let text=String(value ?? ''); if (/^[=+\-@]/.test(text)) text="'"+text; return '"' + text.replace(/"/g, '""') + '"'; }
function csvDocument(headers, rows) {
    return '\uFEFF' + [headers, ...rows].map(row => row.map(csvCell).join(',')).join('\r\n') + '\r\n';
}
function summaryTable(data) {
    if (!data || !data.providers) return '<div class="alert alert-danger">Report unavailable</div>';
    let html = '<table class="table table-striped"><thead><tr><th>{{ lang._('Provider') }}</th><th>{{ lang._('Cycle') }}</th><th>{{ lang._('Download') }}</th><th>{{ lang._('Upload') }}</th><th>{{ lang._('Used') }}</th><th>{{ lang._('Remaining') }}</th><th>{{ lang._('Daily budget') }}</th><th>{{ lang._('Projected') }}</th></tr></thead><tbody>';
    for (const item of data.providers) {
        const style = item.warning ? ' class="danger"' : '';
        const status = item.available ? '' : '<br><small class="text-danger">' + esc(item.error) + '</small>';
        html += `<tr${style}><td><b>${esc(item.name)}</b><br><small>${esc(item.logical_interface)} → ${esc(item.interface)}</small>${status}</td><td>${item.start}<br>${item.end}</td><td>${gb(item.rx)}</td><td>${gb(item.tx)}</td><td>${gb(item.used)} (${Number(item.percent).toFixed(2)}%)</td><td>${gb(item.remaining)}</td><td>${gb(item.daily_budget)}</td><td>${gb(item.projected)}</td></tr>`;
    }
    return html + '</tbody></table><small>Generated: ' + esc(data.generated_at) + '</small>';
}
function historyTable(data) {
    if (!data || !data.providers) return '<div class="alert alert-danger">Report unavailable</div>';
    let html = '';
    for (const provider of data.providers) {
        html += '<h3>' + esc(provider.name) + '</h3><table class="table table-condensed table-striped"><thead><tr><th>{{ lang._('Date') }}</th><th>{{ lang._('Download') }}</th><th>{{ lang._('Upload') }}</th><th>{{ lang._('Total') }}</th></tr></thead><tbody>';
        for (const row of provider.rows) {
            const isDate = /^\d{4}-\d{2}-\d{2}$/.test(String(row.date));
            const dateCell = isDate
                ? `<a href="#" class="wq-drill" data-drill="date" data-value="${esc(row.date)}" title="{{ lang._('Click to inspect consumers and sites on this date') }}"><b><i class="fa fa-calendar-check-o text-primary"></i> ${esc(row.date)}</b></a>`
                : esc(row.date);
            html += `<tr><td>${dateCell}</td><td>${gb(row.rx)}</td><td>${gb(row.tx)}</td><td><b>${gb(row.total)}</b></td></tr>`;
        }
        html += '</tbody></table>';
    }
    return html;
}
function consumerTable(rows, key) {
    if (!rows || !rows.length) return '<div class="alert alert-info">No traffic data is available for this period.</div>';
    let html = key === 'name'
        ? '<table class="table table-striped"><thead><tr><th>{{ lang._('Device') }}</th><th title="Internet-bound traffic only. This is what counts against the quota.">{{ lang._('Internet (quota)') }}</th><th title="Includes traffic to other devices on your LAN">{{ lang._('Download, incl. LAN') }}</th><th title="Includes traffic to other devices on your LAN">{{ lang._('Upload, incl. LAN') }}</th><th title="Includes traffic to other devices on your LAN">{{ lang._('Total, incl. LAN') }}</th></tr></thead><tbody>'
        : '<table class="table table-striped"><thead><tr><th>{{ lang._('Attributed domain') }}</th><th>{{ lang._('Observed IPs') }}</th><th>{{ lang._('Attributed total') }}</th></tr></thead><tbody>';
    for (const row of rows) {
        if (key === 'name') {
            html += `<tr><td><a href="#" class="wq-drill" data-drill="device" data-value='${esc(row.ip)}' title="Show the sites this device used"><b>${esc(row.name)}</b></a><br><small>${esc(row.ip)}</small></td><td><b>${gb(row.wan_total||0)}</b></td><td>${gb(row.download)}</td><td>${gb(row.upload)}</td><td class="text-muted">${gb(row.total)}</td></tr>`;
        } else {
            html += `<tr><td><a href="#" class="wq-drill" data-drill="domain" data-value='${esc(row.domain)}' title="Show the devices that used this site"><b>${esc(row.domain)}</b></a> <a href="#" class="wq-drill wq-muted" data-drill="explain" data-value='${esc(row.domain)}' title="Identify this domain">{{ lang._('why?') }}</a></td><td>${row.ip_count}</td><td><b>${gb(row.total)}</b></td></tr>`;
        }
    }
    return html + '</tbody></table>';
}
let currentSummaryData = null, currentConsumerData = null;
let currentIntelligenceData = null;
/*
 * What the guardrail is actually doing.
 *
 * This printed "(dry-run)" whenever the guardrail could not act, which includes
 * enforcement simply being switched off — the default. A firewall with enforcement off
 * therefore looked like one in dry-run, and someone who had deliberately gone live
 * elsewhere read it as their setting having been reverted.
 */
function guardrailState(policy) {
    switch ((policy || {}).state) {
        case 'live': return '(enforcing)';
        case 'dry_run': return '(dry-run)';
        case 'observe_only': return '(observe only)';
        case 'off': return '(enforcement off)';
        default: return '';
    }
}
function intelligenceCards(data){const providers=data?.summary?.providers||[];return providers.map(p=>{const f=p.forecast||{},q=p.quality||{},policy=p.policy||{},movement=p.movement;const trend=movement?(movement.used_delta>=0?'▲ ':'▼ ')+gb(Math.abs(movement.used_delta))+' in 24h':'Collecting 24h comparison';return `<div class="wq-card" data-filter="${esc((p.name+' '+f.risk+' '+policy.recommended).toLowerCase())}"><div class="wq-muted">${esc(p.logical_interface)} · ${esc(q.status||'unknown')}</div><h3><a href="#" class="wq-drill" data-drill="provider" data-value='${esc(p.name)}' title="Show which devices use this WAN most">${esc(p.name)}</a></h3><div class="wq-metric wq-risk-${esc(f.risk||'on_track')}">${esc((f.risk||'unknown').replace('_',' ').toUpperCase())}</div><div>${f.exhaustion_date?'Exhaustion '+esc(f.exhaustion_date):'Projected within allowance'}</div><div><b>${esc(trend)}</b></div><div class="wq-muted">Latency ${Number(q.latency||0).toFixed(1)} ms · Loss ${Number(q.loss||0).toFixed(1)}% · Guardrail ${esc(policy.recommended||'observe')} ${esc(guardrailState(policy))}${policy.override_ignored?' · '+esc('{{ lang._("override ignored: reserve reached") }}'):''}${policy.on_pace?' · '+esc('{{ lang._("on pace to renewal") }}'):''}</div></div>`}).join('');}
function intelligenceDetails(data){const anomalies=data.anomalies||[],archives=data.archives||[],patterns=data.patterns||[],domains=(data?.consumers?.domains||[]).slice(0,30);let html='<h3>{{ lang._('Domain intelligence') }}</h3><table class="table table-striped"><thead><tr><th>{{ lang._('Domain') }}</th><th>{{ lang._('Category') }}</th><th>{{ lang._('Traffic') }}</th><th>{{ lang._('First seen') }}</th><th>{{ lang._('Last seen') }}</th></tr></thead><tbody>';for(const d of domains)html+=`<tr data-filter="${esc((d.domain+' '+d.category).toLowerCase())}"><td><b>${esc(d.domain)}</b></td><td>${esc(d.category||'Other')}</td><td>${gb(d.total)}</td><td>${d.first_seen?new Date(d.first_seen*1000).toLocaleString():'—'}</td><td>${d.last_seen?new Date(d.last_seen*1000).toLocaleString():'—'}</td></tr>`;html+='</tbody></table><h3>{{ lang._('Recent anomalies') }}</h3><table class="table table-striped"><thead><tr><th>{{ lang._('Time') }}</th><th>{{ lang._('Severity') }}</th><th>{{ lang._('Subject') }}</th><th>{{ lang._('Finding') }}</th></tr></thead><tbody>';for(const a of anomalies)html+=`<tr data-filter="${esc((a.subject+' '+a.kind+' '+a.severity).toLowerCase())}"><td>${new Date(a.ts*1000).toLocaleString()}</td><td><span class="label label-${a.severity==='critical'?'danger':'warning'}">${esc(a.severity)}</span></td><td>${esc(a.subject)}</td><td>${esc(a.message)}</td></tr>`;html+='</tbody></table><h3>{{ lang._('Weekday / weekend pattern') }}</h3><table class="table table-striped"><thead><tr><th>{{ lang._('Provider') }}</th><th>{{ lang._('Average weekday') }}</th><th>{{ lang._('Average weekend day') }}</th></tr></thead><tbody>';for(const p of patterns)html+=`<tr data-filter="${esc(p.provider.toLowerCase())}"><td>${esc(p.provider)}</td><td>${gb(p.weekday_average)}</td><td>${gb(p.weekend_average)}</td></tr>`;html+='</tbody></table><h3>{{ lang._('Completed billing cycles') }}</h3><table class="table table-striped"><thead><tr><th>{{ lang._('Provider') }}</th><th>{{ lang._('Cycle') }}</th><th>{{ lang._('Used') }}</th><th>{{ lang._('Quota') }}</th><th>{{ lang._('Utilization') }}</th></tr></thead><tbody>';for(const a of archives)html+=`<tr data-filter="${esc(a.provider.toLowerCase())}"><td>${esc(a.provider)}</td><td>${esc(a.start)} → ${esc(a.end)}</td><td>${gb(a.used)}</td><td>${gb(a.quota)}</td><td>${(a.used/a.quota*100).toFixed(1)}%</td></tr>`;return html+'</tbody></table>';}
function categoryPalette(count) {
    // Repeat the accent palette rather than generating random hues, so a category
    // keeps the same colour between the chart and the share list beneath it.
    const out = [];
    for (let i = 0; i < count; i++) out.push(wqColors[i % wqColors.length]);
    return out;
}
function renderCategoryBreakdown(data) {
    const breakdown = data && data.category_breakdown;
    const rows = (breakdown && breakdown.categories) || [];
    if (!rows.length) {
        $('#categoryShares').html('<div class="wq-muted">' + esc('No attributed traffic to categorise for this period.') + '</div>');
        makeChart('categoryChart', {type:'pie', data:{labels:[],datasets:[{data:[]}]}, options:{responsive:true,maintainAspectRatio:false}});
        return;
    }
    const colors = categoryPalette(rows.length);
    const chartOpts = {
        responsive:true, maintainAspectRatio:false,
        plugins:{
            legend:{display:false},
            tooltip:{callbacks:{label:(ctx)=>{
                const row = rows[ctx.dataIndex];
                return ' ' + row.name + ' — ' + row.percent.toFixed(1) + '% (' + gb(row.total) + ')';
            }}}
        }
    };
    chartOpts.onClick = (event, elements) => {
        if (elements.length) openDrillByKind('category', rows[elements[0].index].name);
    };
    makeChart('categoryChart', {
        type:'pie',
        data:{labels:rows.map(r=>r.name),datasets:[{data:rows.map(r=>r.total),backgroundColor:colors,borderWidth:0}]},
        options: chartOpts
    });
    let html = '<div class="wq-muted" style="margin-bottom:6px">' + esc('Top ' + (breakdown.top_n || 10)) + '</div>';
    rows.forEach((row, index) => {
        const others = row.name === 'Others' || row.name === 'Uncategorised';
        const folded = row.categories_folded ? ' (' + row.categories_folded + ')' : '';
        const clickable = row.name !== 'Others';
        html += '<div class="wq-share-row' + (others ? ' wq-share-others' : '') + '">'
             +  '<span class="wq-share-dot" style="background:' + colors[index] + '"></span>'
             +  '<span class="wq-share-name">'
             +  (clickable
                 ? '<a href="#" class="wq-drill" data-drill="category" data-value=\'' + esc(row.name) + '\'>' + esc(row.name) + '</a>'
                 : esc(row.name + folded))
             +  '</span>'
             +  '<span class="wq-muted">' + gb(row.total) + '</span>'
             +  '<span class="wq-share-pct">' + row.percent.toFixed(1) + '%</span>'
             +  '</div>';
    });
    if (breakdown.note) html += '<div class="wq-muted" style="margin-top:8px">' + esc(breakdown.note) + '</div>';
    $('#categoryShares').html(html);
}

function categoryDetail(name) {
    // Built from the payload already loaded for this tab: every domain carries its
    // category and the device/domain matrix is present, so no extra request.
    const consumer = (currentIntelligenceData && currentIntelligenceData.consumers) || {};
    const wanted = String(name || '').toLowerCase();
    const domains = (consumer.domains || []).filter(d => String(d.category || '').toLowerCase() === wanted)
        .sort((a, b) => b.total - a.total);
    const names = new Set(domains.map(d => d.domain));
    const devices = {};
    for (const row of consumer.device_domains || []) {
        if (!names.has(row.domain)) continue;
        const entry = devices[row.device] || (devices[row.device] = {device: row.device, name: row.name, total: 0, domains: 0});
        entry.total += row.total;
        entry.domains += 1;
    }
    return {
        domains,
        devices: Object.values(devices).sort((a, b) => b.total - a.total),
        total: domains.reduce((sum, d) => sum + d.total, 0),
    };
}
function showCategory(name) {
    if (!name || name === 'Others') return;
    const detail = categoryDetail(name);
    const breakdown = (currentIntelligenceData && currentIntelligenceData.category_breakdown) || {};
    const share = (breakdown.categories || []).find(c => c.name === name);
    let html = drillBackBar('category') + drillHeader(name, 'what this category is made of',
        gb(detail.total), share ? share.percent.toFixed(1) + '% of attributed traffic' : 'attributed traffic');
    /* No per-drill clear control: the shared Back button in the header replaces it. */
    if (!detail.domains.length) {
        return $('#intelligenceDetail').html(html + '<div class="alert alert-info">'
            + esc('No attributed traffic in this category for this period.') + '</div>');
    }
    const top = detail.domains[0].total || 1;
    html += '<div class="wq-grid"><div class="wq-card"><h3>{{ lang._("Sites in this category") }}</h3>'
         +  '<table class="table table-condensed table-striped"><thead><tr><th>{{ lang._("Site") }}</th>'
         +  '<th style="width:28%">{{ lang._("Share") }}</th><th>{{ lang._("Traffic") }}</th></tr></thead><tbody>';
    for (const d of detail.domains) {
        html += '<tr><td><a href="#" class="wq-drill" data-drill="domain" data-value=\'' + esc(d.domain) + '\'>'
             +  esc(d.domain) + '</a></td><td>' + shareBar(d.total / top, '#8b5cf6') + '</td><td><b>'
             +  gb(d.total) + '</b></td></tr>';
    }
    html += '</tbody></table></div><div class="wq-card"><h3>{{ lang._("Devices using it") }}</h3>';
    if (!detail.devices.length) {
        html += '<div class="wq-muted">' + esc('No device could be attributed to these sites.') + '</div>';
    } else {
        const topDevice = detail.devices[0].total || 1;
        html += '<table class="table table-condensed table-striped"><thead><tr><th>{{ lang._("Device") }}</th>'
             +  '<th style="width:28%">{{ lang._("Share") }}</th><th>{{ lang._("Traffic") }}</th></tr></thead><tbody>';
        for (const dev of detail.devices) {
            html += '<tr><td><a href="#" class="wq-drill" data-drill="device" data-value=\'' + esc(dev.device) + '\'>'
                 +  '<b>' + esc(dev.name) + '</b></a><br><small class="wq-muted">' + esc(dev.device)
                 +  ' · ' + dev.domains + ' {{ lang._("site(s)") }}</small></td><td>'
                 +  shareBar(dev.total / topDevice, '#3b82f6') + '</td><td><b>' + gb(dev.total) + '</b></td></tr>';
        }
        html += '</tbody></table>';
    }
    html += '</div></div><div class="wq-muted">'
         +  esc('Device totals count only this category\'s sites, so they are not each device\'s overall usage. They can sum to less than the category total, because the device/site matrix is capped and a site counted here may have no matrix row.')
         +  '</div>';
    $('#intelligenceDetail').html(html);
}

function renderApps(data) {
    const breakdown = data && data.app_breakdown;
    const rows = (breakdown && breakdown.apps) || [];
    if (!rows.length) {
        $('#appShares').html('<div class="wq-muted">' + esc('No attributed traffic to break down for this period.') + '</div>');
        $('#appTable').empty();
        return;
    }
    const colors = categoryPalette(rows.length);
    makeChart('appChart', {
        type: 'pie',
        data: {labels: rows.map(r => r.name), datasets: [{data: rows.map(r => r.total), backgroundColor: colors, borderWidth: 0}]},
        options: {
            responsive: true, maintainAspectRatio: false,
            plugins: {legend: {display: false}, tooltip: {callbacks: {label: ctx => {
                const row = rows[ctx.dataIndex];
                return ' ' + row.name + ' — ' + row.percent.toFixed(1) + '% (' + gb(row.total) + ')';
            }}}},
            onClick: (event, elements) => { if (elements.length) openDrillByKind('app', rows[elements[0].index].name); }
        }
    });
    let shares = '<div class="wq-muted" style="margin-bottom:6px">' + esc('Top ' + (breakdown.top_n || 10)) + '</div>';
    rows.forEach((row, index) => {
        const rollup = row.name === 'Others';
        const folded = row.apps_folded ? ' (' + row.apps_folded + ')' : '';
        shares += '<div class="wq-share-row' + (rollup ? ' wq-share-others' : '') + '">'
               +  '<span class="wq-share-dot" style="background:' + colors[index] + '"></span>'
               +  '<span class="wq-share-name">'
               +  (rollup ? esc(row.name + folded)
                          : '<a href="#" class="wq-drill" data-drill="app" data-value=\'' + esc(row.name) + '\'>' + esc(row.name) + '</a>')
               +  '</span><span class="wq-muted">' + gb(row.total) + '</span>'
               +  '<span class="wq-share-pct">' + row.percent.toFixed(1) + '%</span></div>';
    });
    if (breakdown.note) shares += '<div class="wq-muted" style="margin-top:8px">' + esc(breakdown.note) + '</div>';
    $('#appShares').html(shares);

    let table = '<table class="table table-striped"><thead><tr><th>{{ lang._("App") }}</th>'
              + '<th style="width:32%">{{ lang._("Share") }}</th><th>{{ lang._("Traffic") }}</th>'
              + '<th>{{ lang._("Percent") }}</th></tr></thead><tbody>';
    const top = rows[0].total || 1;
    rows.forEach((row, index) => {
        const rollup = row.name === 'Others';
        table += '<tr><td>' + (rollup ? '<i>' + esc(row.name) + '</i>'
                    : '<a href="#" class="wq-drill" data-drill="app" data-value=\'' + esc(row.name) + '\'><b>' + esc(row.name) + '</b></a>')
              +  '</td><td>' + shareBar(row.total / top, colors[index]) + '</td><td><b>' + gb(row.total)
              +  '</b></td><td>' + row.percent.toFixed(1) + '%</td></tr>';
    });
    $('#appTable').html(table + '</tbody></table>');
}
function showApp(name) {
    // An app is a set of domains. Show which domains carried it and which devices
    // used them, reusing the same drill targets as everywhere else.
    if (!name || name === 'Others') return;
    const consumer = (currentIntelligenceData && currentIntelligenceData.consumers) || {};
    const wanted = String(name).toLowerCase();
    const domains = (consumer.domains || []).filter(d => {
        const dn = String(d.domain || '').toLowerCase();
        return dn === wanted || dn.endsWith('.' + wanted) || wanted.indexOf(dn) >= 0;
    }).sort((a, b) => b.total - a.total);
    let html = drillBackBar('app') + drillHeader(name, '{{ lang._("domains carrying this app") }}',
        gb(domains.reduce((s, d) => s + d.total, 0)), domains.length + ' {{ lang._("domain(s)") }}');
    if (!domains.length) {
        return $('#appsDetail').html(html + '<div class="alert alert-info">'
            + esc('This entry groups traffic by transport rather than by domain, so it has no domain list. Unnamed traffic cannot be attributed to specific sites.')
            + '</div>');
    }
    const top = domains[0].total || 1;
    html += '<table class="table table-condensed table-striped"><thead><tr><th>{{ lang._("Site") }}</th>'
         +  '<th style="width:30%">{{ lang._("Share") }}</th><th>{{ lang._("Traffic") }}</th></tr></thead><tbody>';
    for (const d of domains) {
        html += '<tr><td><a href="#" class="wq-drill" data-drill="domain" data-value=\'' + esc(d.domain) + '\'>'
             +  esc(d.domain) + '</a></td><td>' + shareBar(d.total / top, '#8b5cf6') + '</td><td><b>'
             +  gb(d.total) + '</b></td></tr>';
    }
    $('#appsDetail').html(html + '</tbody></table>');
}
let sessionPrevious = null, sessionTimer = null;
function rate(bytes, seconds) {
    if (!seconds || seconds <= 0 || bytes <= 0) return null;
    return bytes / seconds;
}
function rateText(value) {
    if (value === null) return '<span class="wq-muted">—</span>';
    const mbit = value * 8 / 1e6;
    return '<b>' + (mbit >= 1 ? mbit.toFixed(2) + ' Mbit/s' : (value / 1024).toFixed(0) + ' KB/s') + '</b>';
}
function deviceTable(data) {
    const rows = (data.devices || []).slice();
    if (!rows.length) return '<div class="alert alert-info">' + esc('No live WAN sessions from LAN devices right now.') + '</div>';
    // Rates come from the change since the previous poll: state counters are
    // cumulative, so a single reading cannot show a rate at all.
    const elapsed = sessionPrevious ? (data.collected_at - sessionPrevious.collected_at) : 0;
    const before = {};
    for (const row of (sessionPrevious && sessionPrevious.devices) || []) before[row.device] = row;
    rows.sort((a, b) => (b.download + b.upload) - (a.download + a.upload));
    const top = rows[0] ? (rows[0].download + rows[0].upload) || 1 : 1;
    let html = '<table class="table table-condensed table-striped"><thead><tr>'
             + '<th>{{ lang._("Device") }}</th><th style="width:20%">{{ lang._("Share of live traffic") }}</th>'
             + '<th>{{ lang._("Download") }}</th><th>{{ lang._("Upload") }}</th>'
             + '<th>{{ lang._("Down rate") }}</th><th>{{ lang._("Up rate") }}</th>'
             + '<th>{{ lang._("Sessions") }}</th></tr></thead><tbody>';
    for (const row of rows) {
        const prior = before[row.device];
        const down = prior ? rate(row.download - prior.download, elapsed) : null;
        const up = prior ? rate(row.upload - prior.upload, elapsed) : null;
        html += '<tr><td><a href="#" class="wq-session-device" data-device=\'' + esc(row.device) + '\''
             +  ' title="' + esc('Show only this device\u2019s sessions') + '">'
             +  '<b>' + esc(row.name) + '</b></a><br><small class="wq-muted">' + esc(row.device)
             +  ' &middot; <a href="#" class="wq-drill wq-muted" data-drill="device" data-value=\''
             +  esc(row.device) + '\'' + ' title="' + esc('Open this device in the historical report')
             +  '">' + esc('history') + '</a></small></td>'
             +  '<td>' + shareBar((row.download + row.upload) / top, '#3b82f6') + '</td>'
             +  '<td>' + gb(row.download) + '</td><td>' + gb(row.upload) + '</td>'
             +  '<td>' + rateText(down) + '</td><td>' + rateText(up) + '</td>'
             +  '<td>' + row.sessions + '</td></tr>';
    }
    return html + '</tbody></table>';
}

let currentSessionData = null;
/*
 * Per-session rates, measured between two refreshes.
 *
 * A state counter is cumulative from when the state was created, so the total says how
 * much a session has moved and nothing about how fast it is moving now. Keyed on the
 * flow identity the backend supplies rather than one rebuilt here, which would drift
 * from the key it uses to deduplicate NAT twins.
 */
let sessionRates = {};
let sessionDeviceRates = {};
function computeSessionRates(data) {
    const rates = {};
    const previous = sessionPrevious;
    const elapsed = previous ? (data.collected_at - previous.collected_at) : 0;
    if (previous && elapsed > 0) {
        const before = {};
        for (const row of previous.sessions || []) before[row.key] = row;
        for (const row of data.sessions || []) {
            const was = before[row.key];
            if (!was) continue;
            rates[row.key] = {
                down: Math.max(0, row.download - was.download) * 8 / elapsed,
                up: Math.max(0, row.upload - was.upload) * 8 / elapsed,
            };
        }
    }
    sessionRates = rates;
    const deviceRates = {};
    if (previous && elapsed > 0) {
        const beforeDevices = {};
        for (const row of previous.devices || []) beforeDevices[row.device] = row;
        for (const row of data.devices || []) {
            const was = beforeDevices[row.device];
            if (!was) continue;
            deviceRates[row.device] = {
                down: Math.max(0, row.download - was.download) * 8 / elapsed,
                up: Math.max(0, row.upload - was.upload) * 8 / elapsed,
            };
        }
    }
    sessionDeviceRates = deviceRates;
}
/*
 * How the session table is ordered. "throughput" needs two readings to mean anything,
 * so it falls back to the total until the second refresh lands rather than showing an
 * order built from zeroes.
 */
let sessionOrder = 'total';
function sessionSortValue(row, order) {
    if (order === 'throughput') {
        const measured = sessionRates[row.key];
        if (measured) return (measured.down || 0) + (measured.up || 0);
        return -1;                     // unmeasured sorts below anything measured
    }
    if (order === 'download') return row.download || 0;
    if (order === 'upload') return row.upload || 0;
    if (order === 'age') return row.age_seconds || 0;
    return row.bytes || 0;
}
function sortSessions(rows, order) {
    // Copied before sorting: the array belongs to the last payload, and the device
    // drill-down reads it again.
    return rows.slice().sort(function(a, b) {
        const diff = sessionSortValue(b, order) - sessionSortValue(a, order);
        return diff !== 0 ? diff : (b.bytes || 0) - (a.bytes || 0);
    });
}
function sessionTable(data) {
    const all = (data && data.sessions) || [];
    if (!all.length) return '<div class="alert alert-info">' + esc('No live WAN sessions from LAN devices right now.') + '</div>';
    const rows = sortSessions(all, sessionOrder);
    const head = function(key, label, title) {
        const on = sessionOrder === key;
        return '<th><a href="#" class="wq-session-sort" data-order="' + key + '"'
             + ' title="' + esc(title || ('Sort by ' + label.toLowerCase())) + '">'
             + (on ? '<b>' + esc(label) + ' &#9660;</b>' : esc(label)) + '</a></th>';
    };
    let html = '<table class="table table-condensed table-striped"><thead><tr>'
             + '<th>{{ lang._("Device") }}</th><th>{{ lang._("Destination") }}</th>'
             + '<th>{{ lang._("Via") }}</th>'
             + '<th>{{ lang._("Port") }}</th>'
             + head('throughput', '{{ lang._("Throughput") }}',
                    '{{ lang._("Sort by current rate. Needs two readings, so unmeasured sessions sort last.") }}')
             + '<th>{{ lang._("State") }}</th>'
             + head('age', '{{ lang._("Age") }}')
             + head('total', '{{ lang._("Total") }}',
                    '{{ lang._("Sort by bytes this session has carried since pf created its state") }}')
             + '<th>{{ lang._("Cap it") }}</th></tr></thead><tbody>';
    for (const row of rows) {
        const dest = row.remote_domain
            ? '<a href="#" class="wq-drill" data-drill="domain" data-value=\'' + esc(row.remote_domain) + '\'>' + esc(row.remote_domain) + '</a><br><small class="wq-muted">' + esc(row.remote) + '</small>'
            : esc(row.remote) + '<br><small class="wq-muted">' + esc('no DNS name observed') + '</small>';
        const mins = Math.floor(row.age_seconds / 60), secs = row.age_seconds % 60;
        const measured = sessionRates[row.key];
        const throughput = measured
            ? '<span class="wq-live-down">&#9660; ' + esc(bitRate(measured.down)) + '</span>'
              + '<br><span class="wq-live-up">&#9650; ' + esc(bitRate(measured.up)) + '</span>'
            : '<small class="wq-muted">' + esc('waiting for a second reading') + '</small>';
        /*
         * Offer the registrable domain, not the hostname: a per-session name matches
         * one appliance for one session, while the registrable domain keeps matching.
         */
        const hint = row.cap_hint;
        let cap;
        if (!hint) {
            cap = '<small class="wq-muted">' + esc('no name to cap') + '</small>';
        } else if (hint.allowed) {
            cap = '<button class="btn btn-xs btn-default wq-cap-session" data-domain=\''
                + esc(hint.domain) + '\' title="'
                + esc('Add ' + hint.domain + ' to a service so this traffic is capped with it')
                + '">' + esc(hint.domain) + '</button>';
        } else if (hint.service) {
            /* Already covered: say which service, rather than offering a no-op. */
            cap = '<span class="wq-pill wq-pill-ok" title="' + esc(hint.reason) + '">'
                + esc(hint.service) + '</span>';
        } else {
            /*
             * Offered and refused is worse than not offered: the reader would only find
             * out after picking a service and applying.
             */
            cap = '<button class="btn btn-xs btn-default" disabled title="' + esc(hint.reason)
                + '">' + esc(hint.domain) + '</button>'
                + '<br><small class="wq-muted">' + esc('cannot be capped') + '</small>';
        }
        html += '<tr data-device="' + esc(row.device) + '" data-filter="' + esc(((row.name || '') + ' ' + (row.remote_domain || '') + ' ' + row.remote + ' ' + row.service + ' ' + (row.remote_port || '') + ' ' + (row.via || '')).toLowerCase()) + '">'
             +  '<td><a href="#" class="wq-session-device" data-device=\'' + esc(row.device) + '\''
             +  ' title="' + esc('Show only this device') + '"><b>' + esc(row.name) + '</b></a>'
             +  '<br><small class="wq-muted">' + esc(row.device) + '</small></td>'
             +  '<td>' + dest + '</td>'
             /*
              * Which WAN carried it. Read from the session's post-NAT source address,
              * which is the only thing in a pf state that records the link — the
              * interface field reports "all" because these states are floating. Blank
              * means pf showed no translation, so it is genuinely unknown rather than
              * assumed.
              */
             +  '<td>' + (row.via
                    ? '<span class="wq-pill">' + esc(row.via) + '</span>'
                      + (row.via_interface ? '<br><small class="wq-muted">'
                            + esc(row.via_interface) + '</small>' : '')
                    : '<small class="wq-muted">' + esc('{{ lang._("not translated") }}') + '</small>')
             +  '</td>'
             /*
              * The arrow is markup and must not go through esc(), which turned it into
              * the literal text "&rarr;". The ports either side are escaped separately.
              */
             +  '<td><small>' + esc(row.device_port || '?') + ' &rarr; '
             +  esc(row.remote_port || '?') + '</small>'
             +  '<br><small class="wq-muted">' + esc(row.service) + '</small></td>'
             +  '<td>' + throughput + '</td>'
             +  '<td><small>' + esc(row.state) + '</small></td>'
             +  '<td>' + (mins ? mins + 'm ' : '') + secs + 's</td>'
             +  '<td><b>' + gb(row.bytes) + '</b></td>'
             +  '<td>' + cap + '</td></tr>';
    }
    return html + '</tbody></table>';
}

function renderSessions(data) {
    if (data.status !== 'ok') {
        $('#sessionTable').html('<div class="alert alert-danger">' + esc(data.error || 'Live sessions unavailable') + '</div>');
        return;
    }
    $('#sessionSummary').text(data.shown + ' of ' + data.total_states + ' states shown');
    computeSessionRates(data);
    $('#sessionDevices').html(deviceTable(data));
    $('#sessionTable').html(sessionTable(data));

    const elapsed = sessionPrevious ? (data.collected_at - sessionPrevious.collected_at) : 0;
    const before = {};
    for (const row of (sessionPrevious && sessionPrevious.devices) || []) before[row.device] = row;
    const ranked = (data.devices || []).slice()
        .sort((a, b) => (b.download + b.upload) - (a.download + a.upload)).slice(0, 10);
    const downRates = ranked.map(d => {
        const p = before[d.device];
        return p && elapsed > 0 ? Math.max(0, (d.download - p.download)) * 8 / elapsed / 1e6 : 0;
    });
    const upRates = ranked.map(d => {
        const p = before[d.device];
        return p && elapsed > 0 ? Math.max(0, (d.upload - p.upload)) * 8 / elapsed / 1e6 : 0;
    });
    makeChart('sessionChart', {
        type: 'bar',
        data: {labels: ranked.map(d => d.name), datasets: [
            {label: 'Download Mbit/s', data: downRates, backgroundColor: '#3b82f6'},
            {label: 'Upload Mbit/s', data: upRates, backgroundColor: '#06b6d4'}]},
        options: chartOptions(true)
    });
    sessionPrevious = data;
    currentSessionData = data;
    filterSessions();
    // A drill-down on this pane is live too, so re-render it with the new reading.
    if (activeDrill && activeDrill.kind === 'device') refreshDrill();
}
function scheduleSessions() {
    if (sessionTimer) { clearInterval(sessionTimer); sessionTimer = null; }
    if (!$('#sessionAuto').is(':checked')) return;
    // Only poll while the tab is actually visible; a background timer hitting the
    // state table every few seconds for nobody is pure waste.
    sessionTimer = setInterval(function() {
        if ($('#sessions').hasClass('active')) refreshSessions();
    }, 5000);
}
/*
 * Show one device's sessions.
 *
 * Clicking a device used to leave for the Consumers tab and its historical matrix. What
 * is wanted here is the opposite: stay put and see what that device has open right now.
 */
/*
 * One device's live sessions, as a view rather than a filter.
 *
 * Rendered from whatever the last poll returned, so it keeps updating while open. The
 * device's own totals and rates are repeated here because the summary table that
 * carried them is hidden while this view is up.
 */
function renderDeviceDetail(device, container) {
    const data = currentSessionData || {sessions: [], devices: []};
    const rows = (data.sessions || []).filter(row => String(row.device) === String(device));
    const summary = (data.devices || []).find(row => String(row.device) === String(device));
    const name = (summary && summary.name) || (rows[0] && rows[0].name) || device;
    const measured = summary && sessionDeviceRates[device];
    let html = drillBackBar('device')
             + '<div class="wq-drill-head"><div><h3 style="margin:0">' + esc(name) + '</h3>'
             + '<div class="wq-muted">' + esc(device) + '</div></div>'
             + '<div class="wq-drill-metric">'
             + (measured
                 ? '<div><span class="wq-live-down">&#9660; ' + esc(bitRate(measured.down))
                   + '</span> <span class="wq-live-up">&#9650; ' + esc(bitRate(measured.up))
                   + '</span></div>'
                 : '<div class="wq-muted">' + esc('waiting for a second reading') + '</div>')
             + '<div class="wq-muted">' + esc(rows.length + ' open session(s)')
             + (summary ? ' \u00b7 ' + esc(gb(summary.download) + ' down, ' + gb(summary.upload) + ' up') : '')
             + '</div>'
             /*
              * Which links this device is actually using. A device can hold sessions on
              * both at once, so this is a breakdown rather than one label — and it is
              * the quickest way to see that a device the balancer meant to move has
              * not moved, because its old sessions are still pinned to the old link.
              */
             + (summary && summary.via && Object.keys(summary.via).length
                 ? '<div class="wq-muted">' + Object.keys(summary.via).sort(
                        (a, b) => summary.via[b] - summary.via[a]).map(
                        name => '<span class="wq-pill">' + esc(name) + '</span> '
                                + esc(gb(summary.via[name]))).join(' \u00b7 ') + '</div>'
                 : '')
             + '</div></div>';
    $(container).html(html + sessionTable({sessions: rows, collected_at: data.collected_at}));
}
/* The tables call this; a device is now a view rather than a filter. */
function filterSessionsByDevice(device) {
    openDrillByKind('device', device);
}

/*
 * Add a session's domain to a service, so its traffic is capped with that service.
 *
 * The service list comes from the catalogue rather than being hard-coded, so a service
 * discovered and accepted earlier can be chosen here too. The hostname is stored in the
 * address book, which an upgrade does not discard.
 */
function capSessionDomain(domain) {
    const services = ((currentLimitCatalogue && currentLimitCatalogue.services) || []);
    if (!services.length) {
        ajaxCall('/api/wanquota/limits/get', {}, function(data) {
            currentLimitCatalogue = data;
            capSessionDomain(domain);
        });
        return;
    }
    const options = services.map(s => '<option value="' + esc(s.service) + '">'
        + esc(s.label) + (s.discovered ? ' (discovered)' : '') + '</option>').join('');
    $('#sessionCapBox').html(
        '<div class="wq-action-box">'
        + '<b>' + esc('Add ' + domain + ' to a service') + '</b>'
        + '<select id="sessionCapService" class="form-control" style="max-width:280px">' + options + '</select>'
        + '<button id="sessionCapApply" class="btn btn-primary" data-domain=\'' + esc(domain) + '\'>'
        + esc('Add and apply') + '</button>'
        + '<a href="#" id="sessionCapCancel">' + esc('cancel') + '</a>'
        + '<span class="wq-muted">' + esc('Its addresses join that service\u2019s cap once resolved. '
            + 'Nothing is capped unless that service already has a limit set.') + '</span>'
        + '</div>');
}
let currentLimitCatalogue = null;
function filterSessions() {
    const query = String($('#sessionSearch').val() || '').toLowerCase();
    $('#sessionTable tr[data-filter]').each(function() {
        $(this).toggle(!query || String($(this).data('filter')).includes(query));
    });
}
function refreshSessions() { ajaxCall('/api/wanquota/report/sessions', {}, renderSessions); }

let limitData = null;
/*
 * Services the catalogue does not know yet.
 *
 * Deliberately a proposal with its evidence rather than something applied: accepting a
 * candidate makes it shapeable, and shaping the wrong thing throttles traffic the
 * household needs. A candidate that cannot be capped says so before anyone accepts it,
 * because accepting it would produce a limit the planner then refuses.
 */
function renderDiscovered(data) {
    $('#rescanDiscovery').prop('disabled', false);
    const rows = (data.services || []).filter(item => item.status === 'new');
    if (data.status !== 'ok') {
        $('#discoveredServices').html('<div class="alert alert-danger">'
            + esc(data.error || 'Discovery data is unavailable') + '</div>');
        return;
    }
    if (!rows.length) {
        $('#discoveredServices').html('<div class="alert alert-info">'
            + esc('Nothing new. Every service moving real traffic is already known.')
            + '</div>');
        return;
    }
    /*
     * Candidates that cannot be limited are collapsed rather than listed first. On a
     * live network the top entry by traffic was a domain whose every address is shared
     * with a CDN, so the list opened with something nobody could act on.
     */
    const usable = rows.filter(row => row.cappable);
    const blocked = rows.filter(row => !row.cappable);
    let html = discoveredTable(usable, false);
    if (!usable.length) {
        html = '<div class="alert alert-info">'
             + esc('Nothing new that could be limited. Anything found is shown below.')
             + '</div>';
    }
    if (blocked.length) {
        html += '<div style="margin-top:10px"><a href="#" id="showBlockedDiscovery">'
             +  esc(blocked.length + ' more that cannot be limited') + '</a>'
             +  ' <span class="wq-muted">'
             +  esc('shared addresses or a CDN, so capping them would hit unrelated traffic')
             +  '</span></div>'
             +  '<div id="blockedDiscovery" style="display:none;margin-top:8px">'
             +  discoveredTable(blocked, true) + '</div>';
    }
    $('#discoveredServices').html(html);
}
function discoveredTable(rows, blocked) {
    if (!rows.length) return '';
    let html = '<table class="table table-condensed table-striped"><thead><tr>'
             + '<th>{{ lang._("Service") }}</th><th>{{ lang._("Traffic") }}</th>'
             + '<th>{{ lang._("Evidence") }}</th><th>{{ lang._("Can be limited") }}</th>'
             + '<th></th></tr></thead><tbody>';
    for (const row of rows) {
        const named = row.named_from === 'known domain'
            ? '<span class="wq-pill wq-pill-ok">' + esc('recognised') + '</span>'
            : '<span class="wq-pill">' + esc('named after its domain') + '</span>';
        const belongs = row.belongs_to
            ? '<br><small class="wq-pill wq-pill-warn" title="'
              + esc('Most of its addresses already serve that service, so this is likely one of its delivery domains rather than a new service.')
              + '">' + esc('likely part of ' + row.belongs_to) + '</small>'
            : '';
        html += '<tr' + (row.infrastructure ? ' class="wq-limit-off"' : '') + '>'
             +  '<td><b>' + esc(row.label) + '</b>'
             +  (row.infrastructure ? ' <span class="wq-pill" title="'
                  + esc('A shared CDN, not a service anyone means to limit.') + '">'
                  + esc('infrastructure') + '</span>' : '')
             +  '<br><small class="wq-muted">' + esc(row.domain) + ' · ' + esc(row.category)
             +  '</small>' + belongs + '</td>'
             +  '<td>' + esc(bytesLabel(row.bytes_seen)) + '</td>'
             +  '<td>' + named + '<br><small class="wq-muted">'
             +  esc(row.hostname_count + ' hostname(s), ' + row.addresses + ' address(es)'
                    + (row.shared ? ', ' + row.shared + ' shared' : ''))
             +  '</small></td>'
             +  '<td>' + (row.cappable
                    ? '<span class="wq-pill wq-pill-ok">' + esc('yes') + '</span>'
                    : '<span class="wq-pill wq-pill-warn" title="' + esc(row.blocked_reason || '')
                      + '">' + esc('no') + '</span>'
                      + '<br><small class="wq-muted">' + esc(row.blocked_reason || '') + '</small>')
             +  '</td>'
             +  '<td>'
             +  (row.cappable
                    ? '<button class="btn btn-xs btn-primary wq-accept" data-domain=\'' + esc(row.domain) + '\'>'
                      + esc('Accept') + '</button> '
                    : '')
             +  '<button class="btn btn-xs btn-default wq-ignore" data-domain=\'' + esc(row.domain) + '\'>'
             +  esc('Ignore') + '</button></td></tr>';
    }
    return html + '</tbody></table>';
}
function refreshDiscovered(rescan) {
    if (rescan) {
        $('#rescanDiscovery').prop('disabled', true);
        $('#discoveredServices').html('<div class="alert alert-info">'
            + esc('Looking at what the network has been resolving…') + '</div>');
    }
    ajaxCall('/api/wanquota/limits/discovered', rescan ? {rescan: 1} : {}, renderDiscovered);
}
function decideService(domain, decision) {
    ajaxCall('/api/wanquota/limits/decide', {domain: domain, decision: decision},
        function(result) {
            if (result.status !== 'ok') {
                $('#limitStatus').html('<div class="alert alert-danger">'
                    + esc(result.error || 'The decision could not be recorded') + '</div>');
                return;
            }
            // An accepted service joins the catalogue, so the service list is rebuilt.
            refreshDiscovered(false);
            if (decision === 'accept') refreshLimits();
        });
}
/*
 * The effective state, in words, taken from the configuration rather than from the
 * checkboxes.
 *
 * A checkbox shows what the page last rendered; this shows what the firewall will
 * actually do. Those disagreed once — the tab only reloaded on its first visit, so a
 * change made in Settings left the switches contradicting the configuration — and
 * "am I live or in dry run?" is the one question here that must not be ambiguous.
 */
function renderLimitState(data) {
    if (!data.enabled) {
        $('#limitState').html('<span class="wq-pill">' + esc('limits off') + '</span>');
    } else if (data.dry_run) {
        $('#limitState').html('<span class="wq-pill wq-pill-warn" title="'
            + esc('Pipes and rules are recorded but nothing is shaped.') + '">'
            + esc('DRY RUN — nothing is being shaped') + '</span>');
    } else {
        $('#limitState').html('<span class="wq-pill wq-pill-ok">'
            + esc('live — limits are being enforced') + '</span>');
    }
}
function renderLimits(data) {
    limitData = data;
    $('#limitEnabled').prop('checked', !!data.enabled);
    $('#limitDryRun').prop('checked', !!data.dry_run);
    renderLimitState(data);
    const presets = Object.keys(data.resolutions || {});
    let html = '';
    /*
     * The backend orders built-ins before discovered services; the heading makes that
     * visible rather than leaving it as an ordering a reader has to infer. A discovered
     * entry carries less certainty than a curated one and is labelled as such.
     */
    let seenDiscovered = false;
    for (const service of data.services || []) {
        if (service.discovered && !seenDiscovered) {
            seenDiscovered = true;
            html += '<div class="wq-catalogue-split">'
                 +  '<b>' + esc('{{ lang._("Discovered on this network") }}') + '</b> '
                 +  '<span class="wq-muted">'
                 +  esc('{{ lang._("Added from what your devices resolved, not shipped with the plugin.") }}')
                 +  '</span></div>';
        }
        // Each card states how well the service can actually be matched, because a
        // limit on a service with no observed addresses would do nothing at all.
        let badge;
        if (service.matched) {
            const shared = service.matched.shared_excluded;
            badge = '<span class="wq-pill wq-pill-ok">' + service.matched.addresses + ' '
                  + '{{ lang._("addresses") }}</span>'
                  + (shared ? ' <span class="wq-pill wq-pill-warn" title="'
                      + esc('Excluded because they are shared with other services; capping them would throttle unrelated traffic')
                      + '">' + shared + ' {{ lang._("shared, excluded") }}</span>' : '');
        } else if (service.refused) {
            badge = '<span class="wq-pill wq-pill-warn" title="' + esc(service.refused) + '">'
                  + '{{ lang._("nothing to match yet") }}</span>';
        } else {
            badge = '<span class="wq-pill">{{ lang._("not limited") }}</span>';
        }
        if (service.discovered) {
            badge += ' <span class="wq-pill" title="'
                  + esc('Found on this network and accepted, rather than shipped with the plugin')
                  + '">' + esc('{{ lang._("discovered") }}') + '</span>';
        }
        const options = ['<option value="">{{ lang._("Custom rate") }}</option>'].concat(
            presets.map(p => '<option value="' + esc(p) + '"' + (service.resolution === p ? ' selected' : '') + '>'
                + esc(p.toUpperCase().replace('_', ' ')) + ' — ' + data.resolutions[p] + ' Mbit/s</option>')
        ).join('');
        // Searchable on label, key and hostnames, so "netflix", "update" or a domain
        // all find the right card.
        const haystack = (service.label + ' ' + service.service + ' ' + (service.suffixes || []).join(' ')).toLowerCase();
        html += '<div class="wq-card wq-limit' + (service.selected ? '' : ' wq-limit-off') + '" data-service="' + esc(service.service) + '" data-search="' + esc(haystack) + '">'
             +  '<div class="wq-limit-head">'
             +  '<input type="checkbox" class="limit-on"' + (service.selected ? ' checked' : '') + '>'
             +  '<h3>' + esc(service.label) + '</h3>' + badge + '</div>'
             +  '<div class="wq-limit-row">'
             +  '<select class="form-control limit-res">' + options + '</select>'
             +  '<input class="form-control limit-mbit" type="number" step="0.1" min="0.1" placeholder="{{ lang._("Mbit/s") }}" value="' + esc(service.mbit) + '">'
             +  '</div>'
             +  '<div class="wq-muted">' + esc((service.suffixes || []).slice(0, 3).join(', ')) + '</div>'
             +  '</div>';
    }
    $('#limitCards').html(html || '<div class="alert alert-info">' + esc('No limitable services are available.') + '</div>');
    filterLimits();
}
function filterLimits() {
    const query = String($('#limitSearch').val() || '').toLowerCase().trim();
    let shown = 0;
    $('#limitCards .wq-limit').each(function() {
        // A selected service always stays visible: hiding a card whose switch is on
        // would make it look as though the limit had been removed.
        const selected = $(this).find('.limit-on').is(':checked');
        const match = !query || String($(this).data('search')).includes(query) || selected;
        $(this).toggle(match);
        if (match) shown++;
    });
    const total = $('#limitCards .wq-limit').length;
    $('#limitCount').text(query ? shown + ' / ' + total : total + ' {{ lang._("services") }}');
}
function collectLimits() {
    const limits = [];
    $('#limitCards .wq-limit').each(function() {
        if (!$(this).find('.limit-on').is(':checked')) return;
        limits.push({
            service: $(this).data('service'),
            resolution: $(this).find('.limit-res').val(),
            mbit: $(this).find('.limit-mbit').val(),
        });
    });
    return limits;
}
function saveLimits() {
    const payload = {
        enabled: $('#limitEnabled').is(':checked') ? 1 : 0,
        dry_run: $('#limitDryRun').is(':checked') ? 1 : 0,
        limits: collectLimits(),
    };
    $('#limitStatus').html('<div class="alert alert-info">' + esc('Applying…') + '</div>');
    $('#saveLimits').prop('disabled', true);
    ajaxCall('/api/wanquota/limits/set', payload, function(result) {
        $('#saveLimits').prop('disabled', false);
        if (result.status !== 'ok') {
            const problems = (result.errors || [result.error || 'Save failed']).map(esc).join('<br>');
            $('#limitStatus').html('<div class="alert alert-danger">' + problems + '</div>');
            return;
        }
        const mode = result.dry_run
            ? '{{ lang._("Saved. Dry run is on, so nothing is being shaped yet.") }}'
            : '{{ lang._("Saved and applied.") }}';
        $('#limitStatus').html('<div class="alert alert-success">' + esc(mode) + '</div>');
        refreshLimits();
        loadSettings();
        if (deviceLimitData) refreshDeviceLimits();
    });
}
/*
 * Reload the settings form from the model.
 *
 * Limits and Settings write the same fields — shaper_enabled and shaper_dry_run
 * among them — so whichever page did not make the change was showing a stale value
 * until the page was reloaded. Enabling limits and turning dry-run off from the
 * Limits page left Settings still showing them off, which reads as the save having
 * been lost. Every writer now refreshes the others.
 */
/*
 * Show a setting only when the switch it depends on is on.
 *
 * Seventy-six settings were shown at once, most of them irrelevant: SMTP credentials
 * with email off, guardrail thresholds with enforcement off, nine fields each for two
 * WAN slots that do not exist. The dependencies are declared here rather than inferred,
 * because guessing them from names would hide the wrong things — scheduled_reports
 * needs email, but nothing about its name says so.
 *
 * Nothing is removed and nothing is cleared. A hidden field keeps its stored value, is
 * still submitted with the form, and reappears complete when its switch goes back on.
 */
const FIELD_DEPENDENCIES = {
    alerts_enabled: ['projection_alert_enabled', 'alert_repeat_hours'],
    webhook_enabled: ['webhook_url', 'webhook_format', 'webhook_recipient'],
    email_enabled: ['email_to', 'smtp_host', 'smtp_port', 'smtp_username',
                    'smtp_password'],
    intelligence_enabled: ['intelligence_retention_days', 'anomaly_sigma',
                           'device_groups_json', 'device_policies_json'],
    enforcement_enabled: ['enforcement_dry_run', 'enforcement_policy',
                          'guardrail_thresholds', 'emergency_reserve_gb'],
    device_enforcement_enabled: ['device_enforcement_dry_run'],
    domain_enabled: ['domain_retention_days', 'domain_categories_json'],
    consumers_enabled: ['top_limit'],
};
const PROVIDER_FIELDS = ['name', 'interface', 'quota_gb', 'cycle_day', 'warning_percent',
                         'cycle_cost', 'baseline_gb', 'baseline_cycle', 'topup_gb', 'topup_cycle'];
for (let slot = 1; slot <= 4; slot++) {
    FIELD_DEPENDENCIES['provider' + slot + '_enabled'] =
        PROVIDER_FIELDS.map(suffix => 'provider' + slot + '_' + suffix);
}
/*
 * Settings that need any one of several switches, not a particular one.
 *
 * A scheduled summary is delivered through whichever of webhook and email is enabled —
 * intelligence.py sends it by both, each guarded separately — so filing it under email
 * alone would have hidden a control that still worked with webhook on. The dependency
 * came from the field's name; the code said otherwise.
 */
const FIELD_ANY_OF = {
    scheduled_reports_enabled: ['webhook_enabled', 'email_enabled'],
};
function settingRow(field) {
    /*
     * The row is found by walking up from the input rather than by a row id, because
     * the markup around a field belongs to the OPNsense form partial and is not ours
     * to assume.
     */
    const input = $('[id="wanquota.general.' + field + '"]');
    if (!input.length) return $();
    const row = input.closest('tr');
    return row.length ? row : input.parent();
}
function applyFieldVisibility() {
    /*
     * One pass is enough because no dependent is itself a control: nothing nests, so
     * hiding a row can never leave another row wrongly shown. run.sh asserts that, and
     * if a nested dependency is ever added this has to settle in a loop instead.
     */
    for (const [control, dependents] of Object.entries(FIELD_DEPENDENCIES)) {
        const box = $('[id="wanquota.general.' + control + '"]');
        if (!box.length) continue;
        const on = box.is(':checked');
        for (const field of dependents) settingRow(field).toggle(on);
    }
    for (const [field, controls] of Object.entries(FIELD_ANY_OF)) {
        const any = controls.some(function (control) {
            return $('[id="wanquota.general.' + control + '"]').is(':checked');
        });
        settingRow(field).toggle(any);
    }
}
function loadSettings() {
    return mapDataToFormUI({'frm_wanquota_settings':'/api/wanquota/settings/get'})
        .done(function() {
            formatTokenizersUI();
            $('.selectpicker').selectpicker('refresh');
            applyFieldVisibility();
        });
}
/* Refresh whichever limits view has been opened, after a change made elsewhere. */
function refreshLimitViews() {
    if (limitData) refreshLimits();
    if (deviceLimitData) refreshDeviceLimits();
}
function refreshLimits() { ajaxCall('/api/wanquota/limits/get', {}, renderLimits); }

function renderExplain(data) {
    if (!data || data.status === 'failed' || !data.found) {
        $('#explainResult').html('<div class="alert alert-warning">'
            + esc((data && data.error) || 'That domain could not be identified.') + '</div>');
        return;
    }
    const service = data.service
        ? '<span class="wq-pill wq-pill-ok">' + esc(data.service.label) + '</span>'
        : '<span class="wq-pill">' + esc('No limitable service') + '</span>';
    const app = data.application
        ? '<span class="wq-pill">' + esc(data.application.name) + '</span>' : '';
    const shapeable = data.shapeable
        ? '<span class="wq-pill wq-pill-ok">' + esc('can be limited') + '</span>'
        : '<span class="wq-pill wq-pill-warn">' + esc('cannot be limited') + '</span>';
    let html = '<div class="wq-why"><h3>' + esc(data.domain) + '</h3>'
             + '<div class="wq-why-tags">' + service + app
             + '<span class="wq-pill">' + esc(data.category) + '</span>' + shapeable + '</div>'
             + '<div><b>' + gb(data.total) + '</b> ' + esc('attributed in this period') + '</div>';
    if ((data.devices || []).length) {
        html += '<div class="wq-muted" style="margin-top:6px">' + esc('Used by: ')
             +  data.devices.slice(0, 4).map(d =>
                    '<a href="#" class="wq-drill" data-drill="device" data-value=\'' + esc(d.device) + '\'>'
                    + esc(d.name) + '</a> (' + gb(d.total) + ')').join(', ')
             +  '</div>';
    }
    html += '<ol>' + (data.reasoning || []).map(r => '<li>' + esc(r) + '</li>').join('') + '</ol>';
    if (data.method) html += '<div class="wq-muted" style="margin-top:8px">' + esc(data.method) + '</div>';
    $('#explainResult').html(html + '</div>');
}
function explainDomain(domain) {
    if (!domain) return;
    $('#explainInput').val(domain);
    $('#explainResult').html('<div class="wq-muted">' + esc('Identifying…') + '</div>');
    ajaxCall('/api/wanquota/report/explain?domain=' + encodeURIComponent(domain), {}, renderExplain);
}

let wizardStep = 0;
const WIZARD_LAST = 5;
function showWizardStep(index) {
    wizardStep = Math.max(0, Math.min(WIZARD_LAST, index));
    $('.wq-step').each(function() {
        $(this).toggle(Number($(this).data('step')) === wizardStep);
    });
    $('#wizardSteps li').each(function() {
        const step = Number($(this).data('step'));
        $(this).toggleClass('active', step === wizardStep);
        // Steps already passed are marked done, so progress is visible at a glance.
        $(this).toggleClass('done', step < wizardStep);
    });
    $('#wizardBack').prop('disabled', wizardStep === 0);
    $('#wizardNext').prop('disabled', wizardStep === WIZARD_LAST);
}

let deviceLimitData = null;
function renderDeviceLimits(data) {
    deviceLimitData = data;
    $('#limitEnabled').prop('checked', !!data.enabled);
    $('#limitDryRun').prop('checked', !!data.dry_run);
    renderLimitState(data);
    /*
     * Say up front when this firewall cannot shape uploads. A capture engine using
     * netmap takes packets off the kernel path before ipfw sees them leaving a LAN
     * device, so an upload cap is accepted and then shapes nothing. Saying so here
     * is the difference between a known limitation and a silent failure.
     */
    const uploadOk = data.upload_supported !== false;
    if (uploadOk && data.upload_via_layer2) {
        /*
         * Uploads are shapeable here only through the experimental layer2 path. Say so
         * plainly: the rules are raw ipfw that a firewall or shaper reload removes
         * until the collector restores them, so a cap can lapse briefly.
         */
        $('#deviceLimitCapability').html('<div class="alert alert-warning">'
            + '<b>' + esc('Upload limits are using the experimental layer2 path.') + '</b><br>'
            + esc((data.interception || {}).engine + ' hides LAN egress from the normal '
                  + 'firewall hook, so upload caps are installed as raw ipfw rules outside '
                  + 'the traffic shaper. A firewall or shaper reload removes them until the '
                  + 'five-minute collector puts them back, so a cap can lapse briefly.')
            + '<br><small>' + esc('Use Verify to confirm the upload rule is matching.')
            + '</small></div>');
    } else if (uploadOk) {
        $('#deviceLimitCapability').empty();
    } else {
        const why = (data.interception || {}).reason || '';
        $('#deviceLimitCapability').html('<div class="alert alert-warning">'
            + '<b>' + esc('Upload limits are not available on this firewall.') + '</b><br>'
            + esc(why) + '<br><small>'
            + esc('Download limits work normally. Upload shaping is possible here through '
                  + 'an experimental layer2 path — enable it in Settings under Enforcement '
                  + 'if you want to try it. Use Verify below to see what each rule matched.')
            + '</small></div>');
    }
    const rows = data.devices || [];
    if (!rows.length) {
        $('#deviceLimitTable').html('<div class="alert alert-info">'
            + esc('No devices are currently visible on the LAN.') + '</div>');
        return;
    }
    let html = '<table class="table table-condensed table-striped"><thead><tr>'
             + '<th style="width:34px"></th><th>{{ lang._("Device") }}</th>'
             + '<th>{{ lang._("Matched on") }}</th>'
             + '<th>{{ lang._("Download Mbit/s") }}</th><th>{{ lang._("Upload Mbit/s") }}</th>'
             + '</tr></thead><tbody>';
    for (const row of rows) {
        // The MAC is offered as the key when there is one, because a limit keyed to
        // an address quietly stops applying the moment DHCP moves the device.
        const key = row.key || row.mac || row.address;
        const keyLabel = row.mac
            ? '<span class="wq-pill" title="' + esc('Survives a DHCP address change') + '">MAC</span>'
            : '<span class="wq-pill wq-pill-warn" title="' + esc('No MAC seen, so this limit is tied to the current address') + '">' + esc('address only') + '</span>';
        const search = (row.name + ' ' + row.address + ' ' + (row.mac || '') + ' ' + (row.hostname || '')).toLowerCase();
        html += '<tr data-device="' + esc(key) + '" data-search="' + esc(search) + '">'
             +  '<td><input type="checkbox" class="dev-on"' + (row.selected ? ' checked' : '') + '></td>'
             +  '<td><a href="#" class="wq-drill" data-drill="device" data-value=\'' + esc(row.address) + '\'>'
             +  '<b>' + esc(row.name) + '</b></a><br><small class="wq-muted">' + esc(row.address)
             +  (row.mac ? ' · ' + esc(row.mac) : '') + '</small>'
             +  (row.refused ? '<br><small class="wq-pill wq-pill-warn" title="' + esc(row.refused) + '">'
                    + esc('refused') + '</small>' : '')
             +  '</td><td>' + keyLabel + '</td>'
             +  '<td><input class="form-control dev-down" type="number" step="0.1" min="0.1" style="max-width:110px" value="' + esc(row.mbit) + '"></td>'
             +  '<td><input class="form-control dev-up" type="number" step="0.1" min="0.1" style="max-width:110px"'
             +  (uploadOk ? ' placeholder="{{ lang._("optional") }}"'
                          : ' disabled title="' + esc((data.interception || {}).reason || '') + '"'
                            + ' placeholder="{{ lang._("unavailable") }}"')
             /*
              * Keep showing a configured rate even when the field is disabled. Saving
              * reads disabled inputs too, so blanking it here would quietly delete a
              * rate the user set — and if they later remove the capture engine, the
              * limit they configured would be gone. Refusing to *apply* it is honest;
              * erasing what they configured is not.
              */
             +  ' value="' + esc(row.upload_mbit) + '">'
             +  (row.upload_refused
                    ? '<br><small class="wq-pill wq-pill-warn" title="' + esc(row.upload_refused) + '">'
                      + esc('not applied') + '</small>' : '')
             +  '</td>'
             +  '</tr>';
    }
    $('#deviceLimitTable').html(html + '</tbody></table>');
    filterDeviceLimits();
}
/*
 * Quota and access: one table, one save.
 *
 * The row is the unit of decision — a device's monthly allowance and whether it may
 * reach the internet at all — so both are collected from the same row and posted
 * together. Two endpoints would let one half succeed and leave the page disagreeing
 * with the configuration about what the user just did.
 */
let accessData = null;
function refreshDevicePolicy() {
    $('#accessTable').html('<div class="alert alert-info">' + esc('{{ lang._("Loading devices…") }}') + '</div>');
    ajaxCall('/api/wanquota/device_policy/get', {}, function(data) {
        accessData = data;
        renderDevicePolicy(data);
    });
}
function accessDeadline(until) {
    // datetime-local wants local wall time with no zone, so the offset is removed
    // rather than the value being converted — sending UTC here would show a block
    // ending at the wrong hour to anyone not on UTC.
    if (!until) return '';
    const when = new Date(until * 1000);
    return new Date(when.getTime() - when.getTimezoneOffset() * 60000)
        .toISOString().slice(0, 16);
}
function renderDevicePolicy(data) {
    if (!data || data.status !== 'ok') {
        $('#accessTable').html('<div class="alert alert-danger">'
            + esc((data && data.error) || '{{ lang._("Device policy is unavailable") }}') + '</div>');
        return;
    }
    /*
     * The enforcement state is reported, not offered. A quota only blocks anything
     * when per-device enforcement is on and dry-run is off, and a page that let those
     * be toggled here as well as in Settings would be the second place they could
     * disagree.
     */
    const state = !data.enforcement_enabled
        ? ['warning', '{{ lang._("Per-device quota enforcement is off, so a quota is recorded and nothing is blocked. Turn it on in Settings under Enforcement and limits.") }}']
        : data.enforcement_dry_run
            ? ['warning', '{{ lang._("Per-device quota enforcement is in dry-run, so the plugin records which devices would be blocked and blocks nothing. Turn dry-run off in Settings when the list matches what you intend.") }}']
            : ['success', '{{ lang._("Per-device quota enforcement is live: a device over its quota is blocked from the internet until the month turns or the quota is raised.") }}'];
    $('#accessState').html('<div class="alert alert-' + state[0] + '">' + esc(state[1])
        + '<br><small>' + esc('{{ lang._("A block set below is immediate and independent of those switches — it is an act, not a prediction.") }}') + '</small></div>');
    const rows = data.devices || [];
    if (!rows.length) {
        $('#accessTable').html('<div class="alert alert-info">'
            + esc('{{ lang._("No devices are currently visible on the LAN.") }}') + '</div>');
        return;
    }
    let html = '<table class="table table-condensed table-striped"><thead><tr>'
             + '<th>{{ lang._("Device") }}</th><th>{{ lang._("Monthly quota (GB)") }}</th>'
             + '<th>{{ lang._("Used this month") }}</th>'
             + '<th style="width:60px">{{ lang._("Block") }}</th>'
             + '<th>{{ lang._("Until") }}</th><th>{{ lang._("Reason") }}</th>'
             + '</tr></thead><tbody>';
    for (const row of rows) {
        const search = (row.name + ' ' + row.address + ' ' + (row.mac || '') + ' '
                        + (row.hostname || '')).toLowerCase();
        const share = row.percent === null || row.percent === undefined
            ? '<span class="wq-muted">' + gb(row.used) + '</span>'
            : gb(row.used) + ' <b>(' + Number(row.percent).toFixed(0) + '%)</b>'
              + (row.over_budget ? ' <span class="wq-pill wq-pill-warn">'
                    + esc('{{ lang._("over budget") }}') + '</span>' : '');
        html += '<tr data-device="' + esc(row.key) + '" data-search="' + esc(search) + '">'
             +  '<td><a href="#" class="wq-drill" data-drill="device" data-value=\'' + esc(row.address) + '\'>'
             +  '<b>' + esc(row.name) + '</b></a><br><small class="wq-muted">' + esc(row.address)
             +  (row.mac ? ' · ' + esc(row.mac) : '') + '</small>'
             +  (row.excluded ? '<br><small class="wq-pill" title="'
                    + esc('{{ lang._("Marked excluded, so it is never blocked by a quota or a block") }}')
                    + '">' + esc('{{ lang._("excluded") }}') + '</small>' : '')
             /*
              * Say when a policy is tied to the address rather than the MAC. Two host
              * addresses can reach this firewall behind one MAC, and a MAC that names two
              * devices cannot key either of them — so those rows key on the address, and
              * that is worth knowing because it stops applying if DHCP moves the device.
              */
             +  (row.shared_mac ? '<br><small class="wq-pill wq-pill-warn" title="'
                    + esc('{{ lang._("This MAC is shared with another address on this network, so it cannot identify one device. The policy is tied to the address and will stop applying if DHCP moves it.") }}')
                    + '">' + esc('{{ lang._("address only") }}') + '</small>' : '')
             +  '</td>'
             +  '<td><input class="form-control acc-quota" type="number" step="1" min="1"'
             +  ' style="max-width:110px" placeholder="{{ lang._("none") }}" value="' + esc(row.budget_gb) + '"></td>'
             +  '<td>' + share + '</td>'
             +  '<td><input type="checkbox" class="acc-block"' + (row.blocked ? ' checked' : '') + '>'
             +  (row.blocked && !row.blocked_now
                    ? '<br><small class="wq-pill wq-pill-warn" title="'
                      + esc(row.block_refused || '{{ lang._("Configured but not in force") }}')
                      + '">' + esc('{{ lang._("not in force") }}') + '</small>' : '')
             +  '</td>'
             +  '<td><input class="form-control acc-until" type="datetime-local" style="max-width:200px"'
             +  ' title="' + esc('{{ lang._("Leave empty to block until you remove it") }}') + '"'
             +  ' value="' + esc(accessDeadline(row.until)) + '"></td>'
             +  '<td><input class="form-control acc-reason" type="text" maxlength="200"'
             +  ' placeholder="{{ lang._("optional") }}" value="' + esc(row.reason) + '"></td>'
             +  '</tr>';
    }
    $('#accessTable').html(html + '</tbody></table>');
    filterDevicePolicy();
}
function filterDevicePolicy() {
    const query = String($('#accessSearch').val() || '').toLowerCase().trim();
    let shown = 0;
    $('#accessTable tbody tr').each(function() {
        // A row the user has acted on stays visible whatever the filter says, so a
        // search cannot hide a block that is about to be saved.
        const acted = $(this).find('.acc-block').is(':checked')
                      || String($(this).find('.acc-quota').val() || '') !== '';
        const match = !query || String($(this).data('search')).includes(query) || acted;
        $(this).toggle(match);
        if (match) shown++;
    });
    const total = $('#accessTable tbody tr').length;
    $('#accessCount').text(query ? shown + ' / ' + total : total + ' {{ lang._("devices") }}');
}
function saveDevicePolicy() {
    const quotas = [];
    const blocks = [];
    let invalid = null;
    $('#accessTable tbody tr').each(function() {
        const device = $(this).data('device');
        const quota = String($(this).find('.acc-quota').val() || '').trim();
        // Every row is sent, including the empty ones: an empty quota is how a quota
        // is cleared, and omitting the row would leave the old value in place.
        quotas.push({device: device, budget_gb: quota});
        if (!$(this).find('.acc-block').is(':checked')) return;
        const until = String($(this).find('.acc-until').val() || '').trim();
        let stamp = 0;
        if (until) {
            stamp = Math.floor(new Date(until).getTime() / 1000);
            if (!stamp || stamp <= Math.floor(Date.now() / 1000)) {
                invalid = invalid || device;
                return;
            }
        }
        blocks.push({device: device, until: stamp,
                     reason: String($(this).find('.acc-reason').val() || '').trim()});
    });
    if (invalid) {
        $('#accessStatus').html('<div class="alert alert-danger">'
            + esc(invalid + ': {{ lang._("the block deadline must be in the future") }}') + '</div>');
        return;
    }
    $('#accessStatus').html('<div class="alert alert-info">' + esc('{{ lang._("Applying…") }}') + '</div>');
    $('#saveAccess').prop('disabled', true);
    ajaxCall('/api/wanquota/device_policy/set', {quotas: quotas, blocks: blocks}, function(result) {
        $('#saveAccess').prop('disabled', false);
        if (!result || result.status !== 'ok') {
            $('#accessStatus').html('<div class="alert alert-danger">'
                + ((result && result.errors) || [(result && result.error) || 'Save failed'])
                    .map(esc).join('<br>') + '</div>');
            return;
        }
        const blocked = ((result.block_result || {}).members || []).length;
        const refused = ((result.block_result || {}).skipped || []).length;
        $('#accessStatus').html('<div class="alert alert-success">'
            + esc(result.quotas + ' {{ lang._("quota(s) saved") }}; ' + blocked
                  + ' {{ lang._("device(s) blocked from the internet") }}'
                  + (refused ? '; ' + refused + ' {{ lang._("entr(y/ies) refused — see the row") }}' : ''))
            + '</div>');
        refreshDevicePolicy();
    });
}
function unblockEveryDevice() {
    $('#accessStatus').html('<div class="alert alert-info">' + esc('{{ lang._("Releasing…") }}') + '</div>');
    ajaxCall('/api/wanquota/device_policy/unblock_all', {}, function(result) {
        if (!result || result.status !== 'ok') {
            $('#accessStatus').html('<div class="alert alert-danger">'
                + esc((result && result.error) || '{{ lang._("Could not release the blocks") }}') + '</div>');
            return;
        }
        $('#accessStatus').html('<div class="alert alert-success">'
            + esc('{{ lang._("Every block released. Quotas are untouched.") }}') + '</div>');
        refreshDevicePolicy();
    });
}

/*
 * Client Control: high-visibility, 1-click internet block and unblock manager.
 */
let clientControlData = null;
let clientControlFilter = 'all';

function formatRemainingTime(until) {
    if (!until || until <= 0) {
        return '<span class="label label-danger">' + esc('{{ lang._("Permanent") }}') + '</span>';
    }
    const now = Math.floor(Date.now() / 1000);
    const diff = until - now;
    if (diff <= 0) {
        return '<span class="label label-default">' + esc('{{ lang._("Expired") }}') + '</span>';
    }
    const d = Math.floor(diff / 86400);
    const h = Math.floor((diff % 86400) / 3600);
    const m = Math.floor((diff % 3600) / 60);
    let str = '';
    if (d > 0) str += d + 'd ';
    if (h > 0 || d > 0) str += h + 'h ';
    str += m + 'm';
    const expDate = new Date(until * 1000).toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'});
    return '<span class="label label-warning" title="' + esc(new Date(until * 1000).toLocaleString()) + '">'
         + esc('{{ lang._("Expires in") }} ' + str + ' (' + expDate + ')') + '</span>';
}

function refreshClientsTab() {
    $('#clientListTable').html('<div class="alert alert-info"><i class="fa fa-spinner fa-spin"></i> ' + esc('{{ lang._("Loading network clients…") }}') + '</div>');
    ajaxCall('/api/wanquota/device_policy/get', {}, function(data) {
        clientControlData = data;
        renderClientsTab(data);
    });
}

function renderClientsTab(data) {
    if (!data || !data.devices) {
        $('#clientListTable').html('<div class="alert alert-danger">' + esc('{{ lang._("Unable to load client devices.") }}') + '</div>');
        return;
    }
    const devices = data.devices || [];
    let blockedCount = 0;
    let blockedUsageBytes = 0;

    for (const d of devices) {
        if (d.blocked) {
            blockedCount++;
            blockedUsageBytes += (d.used || 0);
        }
    }

    const totalCount = devices.length;
    const allowedCount = totalCount - blockedCount;

    $('#metricTotalClients').text(totalCount);
    $('#metricBlockedClients').text(blockedCount);
    $('#metricAllowedClients').text(allowedCount);
    $('#metricBlockedUsage').text(gb(blockedUsageBytes));

    $('#countFilterAll').text(totalCount);
    $('#countFilterAllowed').text(allowedCount);
    $('#countFilterBlocked').text(blockedCount);

    // Active Blocked Section
    const blockedDevices = devices.filter(function(d) { return d.blocked; });
    if (blockedDevices.length > 0) {
        $('#activeBlockedSection').show();
        $('#activeBlockedCount').text(blockedDevices.length);
        let bHtml = '<table class="table table-striped table-hover"><thead><tr>'
                  + '<th>{{ lang._("Client Device") }}</th>'
                  + '<th>{{ lang._("Status / Restriction") }}</th>'
                  + '<th>{{ lang._("Duration / Expiry") }}</th>'
                  + '<th>{{ lang._("Reason / Notes") }}</th>'
                  + '<th>{{ lang._("Month Usage") }}</th>'
                  + '<th style="text-align:right">{{ lang._("Action") }}</th>'
                  + '</tr></thead><tbody>';
        for (const b of blockedDevices) {
            const targetId = b.key || b.address;
            bHtml += '<tr data-device="' + esc(targetId) + '">'
                  +  '<td><a href="#" class="wq-drill" data-drill="device" data-value="' + esc(b.address) + '"><b>' + esc(b.name) + '</b></a>'
                  +  '<br><small class="wq-muted">' + esc(b.address) + (b.mac ? ' · ' + esc(b.mac) : '') + '</small></td>'
                  +  '<td><span class="wq-pill" style="background:rgba(239,68,68,0.18);color:#ef4444;font-weight:600"><i class="fa fa-ban"></i> ' + esc('{{ lang._("Internet Blocked") }}') + '</span></td>'
                  +  '<td>' + formatRemainingTime(b.until) + '</td>'
                  +  '<td>' + esc(b.reason || '—') + '</td>'
                  +  '<td><b>' + gb(b.used) + '</b></td>'
                  +  '<td style="text-align:right">'
                  +  '<button class="btn btn-xs btn-success btn-client-unblock" data-device="' + esc(targetId) + '" data-name="' + esc(b.name) + '"><i class="fa fa-unlock"></i> ' + esc('{{ lang._("Unblock") }}') + '</button>'
                  +  '</td></tr>';
        }
        bHtml += '</tbody></table>';
        $('#activeBlockedTable').html(bHtml);
    } else {
        $('#activeBlockedSection').hide();
        $('#activeBlockedTable').empty();
    }

    // All Network Clients Table
    let html = '<table class="table table-striped table-hover" id="tableAllClients"><thead><tr>'
             + '<th>{{ lang._("Client Device") }}</th>'
             + '<th>{{ lang._("Hardware / IP") }}</th>'
             + '<th>{{ lang._("Month WAN Usage") }}</th>'
             + '<th>{{ lang._("Status") }}</th>'
             + '<th style="text-align:right">{{ lang._("Action") }}</th>'
             + '</tr></thead><tbody>';

    for (const row of devices) {
        const search = (row.name + ' ' + row.address + ' ' + (row.mac || '') + ' ' + (row.hostname || '')).toLowerCase();
        const targetId = row.key || row.address;

        let statusBadge = '';
        let actionBtn = '';

        if (row.blocked) {
            statusBadge = '<span class="wq-pill" style="background:rgba(239,68,68,0.18);color:#ef4444;font-weight:600"><i class="fa fa-ban"></i> ' + esc('{{ lang._("Blocked") }}') + '</span>';
            actionBtn = '<button class="btn btn-xs btn-success btn-client-unblock" data-device="' + esc(targetId) + '" data-name="' + esc(row.name) + '"><i class="fa fa-unlock"></i> ' + esc('{{ lang._("Unblock") }}') + '</button>';
        } else if (row.excluded) {
            statusBadge = '<span class="wq-pill" title="' + esc('{{ lang._("Protected infrastructure or excluded device") }}') + '"><i class="fa fa-shield"></i> ' + esc('{{ lang._("Protected") }}') + '</span>';
            actionBtn = '<span class="wq-muted"><small>' + esc('{{ lang._("Protected") }}') + '</small></span>';
        } else {
            statusBadge = '<span class="wq-pill wq-pill-ok"><i class="fa fa-check"></i> ' + esc('{{ lang._("Allowed") }}') + '</span>';
            actionBtn = '<button class="btn btn-xs btn-danger btn-client-prompt-block" data-device="' + esc(targetId) + '" data-name="' + esc(row.name) + '" data-address="' + esc(row.address) + '" data-mac="' + esc(row.mac || '') + '"><i class="fa fa-ban"></i> ' + esc('{{ lang._("Block…") }}') + '</button>';
        }

        const usageDisplay = row.percent !== null && row.percent !== undefined
            ? '<b>' + gb(row.used) + '</b> <small class="wq-muted">(' + Number(row.percent).toFixed(0) + '% of quota)</small>'
            : '<b>' + gb(row.used) + '</b>';

        html += '<tr data-device="' + esc(targetId) + '" data-search="' + esc(search) + '" data-blocked="' + (row.blocked ? '1' : '0') + '">'
             +  '<td><a href="#" class="wq-drill" data-drill="device" data-value="' + esc(row.address) + '"><b>' + esc(row.name) + '</b></a>'
             +  (row.hostname && row.hostname !== row.name ? '<br><small class="wq-muted">' + esc(row.hostname) + '</small>' : '')
             +  '</td>'
             +  '<td><code>' + esc(row.address) + '</code>' + (row.mac ? '<br><small class="wq-muted">' + esc(row.mac) + '</small>' : '') + '</td>'
             +  '<td>' + usageDisplay + '</td>'
             +  '<td>' + statusBadge + '</td>'
             +  '<td style="text-align:right">' + actionBtn + '</td>'
             +  '</tr>';
    }

    html += '</tbody></table>';
    $('#clientListTable').html(html);
    filterClientControlRows();
    renderServicesTab(data.services || [], data.service_blocks || []);
}

function filterClientControlRows() {
    const query = String($('#clientListSearch').val() || '').toLowerCase().trim();
    $('#tableAllClients tbody tr').each(function() {
        const row = $(this);
        const search = String(row.data('search') || '');
        const isBlocked = row.data('blocked') === '1' || row.data('blocked') === 1;

        let typeMatch = true;
        if (clientControlFilter === 'allowed') typeMatch = !isBlocked;
        else if (clientControlFilter === 'blocked') typeMatch = isBlocked;

        const textMatch = !query || search.includes(query);
        row.toggle(typeMatch && textMatch);
    });
}

function renderServicesTab(services, blocks) {
    services = services || [];
    blocks = blocks || [];

    let blockedCount = 0;
    let blockedIps = 0;
    for (const s of services) {
        if (s.blocked) {
            blockedCount++;
            blockedIps += (s.address_count || 0);
        }
    }
    const totalCount = services.length;
    const allowedCount = totalCount - blockedCount;

    $('#metricTotalServices').text(totalCount);
    $('#metricBlockedServices').text(blockedCount);
    $('#metricAllowedServices').text(allowedCount);
    $('#metricBlockedServiceIPs').text(blockedIps);

    // Update Hero PlayStation Curfew button state
    const psBlocked = services.find(function(s) { return s.blocked && String(s.key).toLowerCase() === 'playstation'; });
    if (psBlocked) {
        $('#heroCurfewPlayStation').addClass('active').html('<i class="fa fa-pause-circle"></i> <span>PlayStation Blocked (' + formatRemainingTime(psBlocked.until) + ')</span>');
    } else {
        $('#heroCurfewPlayStation').removeClass('active').html('<i class="fa fa-gamepad"></i> <span>PlayStation Curfew</span>');
    }

    // Update Pillar block badge count
    const clientBlockedCount = clientControlData && clientControlData.devices ? clientControlData.devices.filter(function(d) { return d.blocked; }).length : 0;
    const totalBlockedCount = blockedCount + clientBlockedCount;
    if (totalBlockedCount > 0) {
        $('#wqPillarBlockCount').text(totalBlockedCount).show();
    } else {
        $('#wqPillarBlockCount').hide();
    }

    // Active Blocked Services Section
    const activeBlocks = services.filter(function(s) { return s.blocked; });
    if (activeBlocks.length > 0) {
        $('#activeBlockedServicesSection').show();
        $('#activeBlockedServicesCount').text(activeBlocks.length);
        let bHtml = '<table class="table table-striped table-hover"><thead><tr>'
                  + '<th>{{ lang._("Service / Platform") }}</th>'
                  + '<th>{{ lang._("Category") }}</th>'
                  + '<th>{{ lang._("Status / Restriction") }}</th>'
                  + '<th>{{ lang._("Duration / Expiry") }}</th>'
                  + '<th>{{ lang._("Reason / Notes") }}</th>'
                  + '<th>{{ lang._("Covered IPs") }}</th>'
                  + '<th style="text-align:right">{{ lang._("Action") }}</th>'
                  + '</tr></thead><tbody>';
        for (const s of activeBlocks) {
            bHtml += '<tr data-service="' + esc(s.key) + '">'
                  +  '<td><i class="fa ' + esc(s.icon || 'fa-cubes') + '" style="margin-right:8px;color:#ef4444"></i><b>' + esc(s.label) + '</b></td>'
                  +  '<td><span class="label label-default">' + esc(s.category || 'General') + '</span></td>'
                  +  '<td><span class="wq-pill" style="background:rgba(239,68,68,0.18);color:#ef4444;font-weight:600"><i class="fa fa-ban"></i> ' + esc('{{ lang._("Blocked") }}') + '</span></td>'
                  +  '<td>' + formatRemainingTime(s.until) + '</td>'
                  +  '<td>' + esc(s.reason || '—') + '</td>'
                  +  '<td><span class="badge" style="background:#3b82f6">' + Number(s.address_count || 0) + ' IPs</span></td>'
                  +  '<td style="text-align:right">'
                  +  '<button class="btn btn-xs btn-success btn-service-unblock" data-service="' + esc(s.key) + '" data-name="' + esc(s.label) + '"><i class="fa fa-unlock"></i> ' + esc('{{ lang._("Unblock") }}') + '</button>'
                  +  '</td></tr>';
        }
        bHtml += '</tbody></table>';
        $('#activeBlockedServicesTable').html(bHtml);
    } else {
        $('#activeBlockedServicesSection').hide();
        $('#activeBlockedServicesTable').empty();
    }

    // Grid Cards
    let gHtml = '';
    for (const s of services) {
        const isPlayStation = s.key === 'playstation';
        const cardClass = 'wq-service-card'
                        + (isPlayStation ? ' wq-service-playstation' : '')
                        + (s.blocked ? ' wq-service-blocked' : '')
                        + (s.key === 'xbox' ? ' wq-service-xbox' : '')
                        + (s.key === 'steam_downloads' ? ' wq-service-steam' : '')
                        + (s.key === 'youtube' ? ' wq-service-youtube' : '')
                        + (s.key === 'netflix' ? ' wq-service-netflix' : '')
                        + (s.key === 'tiktok' ? ' wq-service-tiktok' : '');

        let statusBadge = s.blocked
            ? '<span class="wq-pill" style="background:rgba(239,68,68,0.18);color:#ef4444;font-weight:600"><i class="fa fa-ban"></i> ' + esc('{{ lang._("Blocked") }}') + '</span>'
            : '<span class="wq-pill wq-pill-ok"><i class="fa fa-check"></i> ' + esc('{{ lang._("Allowed") }}') + '</span>';

        let actionBtn = s.blocked
            ? '<button class="btn btn-sm btn-success btn-service-unblock" data-service="' + esc(s.key) + '" data-name="' + esc(s.label) + '"><i class="fa fa-unlock"></i> ' + esc('{{ lang._("Unblock") }}') + '</button>'
            : '<button class="btn btn-sm btn-danger btn-service-prompt-block" data-service="' + esc(s.key) + '" data-name="' + esc(s.label) + '"><i class="fa fa-ban"></i> ' + esc('{{ lang._("Block…") }}') + '</button>';

        let metaText = s.blocked
            ? '<div class="wq-service-meta text-danger"><b>' + formatRemainingTime(s.until) + '</b>' + (s.reason ? '<br><small class="wq-muted">' + esc(s.reason) + '</small>' : '') + '</div>'
            : '<div class="wq-service-meta wq-muted">' + (s.address_count > 0 ? esc(s.address_count + ' {{ lang._("destination IPs covered") }}') : esc('{{ lang._("Traffic automatically classified") }}')) + '</div>';

        gHtml += '<div class="' + cardClass + '" data-service="' + esc(s.key) + '" data-search="' + esc((s.label + ' ' + s.category + ' ' + s.key).toLowerCase()) + '">'
              +  '  <div class="wq-service-card-top">'
              +  '    <div class="wq-service-info">'
              +  '      <div class="wq-service-icon"><i class="fa ' + esc(s.icon || 'fa-cubes') + '"></i></div>'
              +  '      <div>'
              +  '        <div class="wq-service-title">' + esc(s.label) + (isPlayStation ? ' <span class="label label-primary" style="font-size:10px;vertical-align:middle">PSN</span>' : '') + '</div>'
              +  '        <div class="wq-service-cat">' + esc(s.category) + '</div>'
              +  '      </div>'
              +  '    </div>'
              +  '    <div>' + statusBadge + '</div>'
              +  '  </div>'
              +     metaText
              +  '  <div class="wq-service-actions">'
              +  '    <span class="wq-muted" style="font-size:11px">' + esc(s.key) + '</span>'
              +  '    ' + actionBtn
              +  '  </div>'
              +  '</div>';
    }
    $('#servicesCardsGrid').html(gHtml);
    filterServicesGrid();
}

function filterServicesGrid() {
    const query = String($('#serviceSearch').val() || '').toLowerCase().trim();
    $('#servicesCardsGrid .wq-service-card').each(function() {
        const search = String($(this).data('search') || '');
        $(this).toggle(!query || search.includes(query));
    });
}

/*
 * Renewal-aware WAN balance.
 *
 * The panel reads the stored plan rather than recomputing, because the collector and
 * the interface must not answer the same question differently. Recalculating is what
 * Save does, and it does it because switches changed.
 */
function refreshBalance() {
    ajaxCall('/api/wanquota/balance/get', {}, renderBalance);
}
function renderBalance(data) {
    if (!data) return;
    $('#balanceEnabled').prop('checked', !!data.enabled);
    $('#balanceDryRun').prop('checked', data.dry_run !== false);
    $('#balanceMaxWeight').val(String(data.max_weight || 10));
    $('#balanceMode').val(data.mode === 'drain' ? 'drain' : 'weights');
    const groups = data.groups || [];
    $('#balanceGroup').html(
        '<option value="">' + esc(groups.length === 1
            ? '{{ lang._("the only group") }}' : '{{ lang._("choose…") }}') + '</option>'
        + groups.map(g => '<option value="' + esc(g.name) + '"'
            + (g.name === data.configured_group ? ' selected' : '') + '>'
            + esc(g.name) + '</option>').join(''));
    const problems = data.problems || [];
    const state = problems.length
        ? ['danger', problems.join('; ')]
        : !data.enabled
            ? ['info', '{{ lang._("Balancing is off. The weights below are what it would write.") }}']
            : data.dry_run
                ? ['warning', '{{ lang._("Dry run: the plan is recorded and no gateway weight is changed.") }}']
                : ['success', '{{ lang._("Live: weights are written whenever the computed ratio moves.") }}'];
    const applied = data.applied || {};
    /*
     * The drain verdict is shown whichever mode is selected, and always with its
     * reason. Concentrating every connection onto one link is a bigger act than
     * changing a ratio, so the panel has to be able to say why it did or did not.
     */
    const drain = data.drain || {};
    const demand = data.demand ? gb(data.demand) + '{{ lang._("/day") }}' : '—';
    let drainBox = '';
    if (drain.reason) {
        drainBox = '<div class="alert alert-' + (drain.engaged ? 'warning' : 'info') + '">'
            + '<b>' + esc(drain.engaged
                ? '{{ lang._("Concentrating: ") }}' + (drain.target || '')
                  + '{{ lang._(" carries the traffic, the rest are failover") }}'
                : '{{ lang._("Not concentrating — both links stay in service") }}')
            + '</b><br>' + esc(drain.reason)
            + '<br><small class="wq-muted">'
            + esc('{{ lang._("Household demand") }}: ' + demand
                  + (data.drain_ceiling_percent
                        ? '{{ lang._(" · a provider past ") }}' + data.drain_ceiling_percent
                          + '{{ lang._("% of its quota is never concentrated onto, whatever its allowance") }}'
                        : ''))
            + '</small></div>';
    }
    $('#balanceStatus').html('<div class="alert alert-' + state[0] + '">' + esc(state[1])
        + (applied.note ? '<br><small>' + esc(applied.note) + '</small>' : '')
        + (applied.error ? '<br><small>' + esc(applied.error) + '</small>' : '')
        + '</div>'
        + ((data.traffic || {}).status === 'mismatch'
            ? '<div class="alert alert-warning"><b>' + esc('{{ lang._("Traffic is not following this plan") }}')
              + '</b><br>' + esc(data.traffic.note) + '</div>'
            : '')
        + drainBox);
    const rows = data.providers || [];
    if (!rows.length) {
        $('#balanceTable').html('<div class="alert alert-info">'
            + esc('{{ lang._("No provider has a measurable allowance yet.") }}') + '</div>');
        return;
    }
    /*
     * Share first, weight second. A weight is not a share: a gateway in a lower tier
     * receives nothing whatever its weight, so "weight 6" beside a link carrying zero
     * is a fair way to be misled — and was. The percentage is computed from the tier
     * layout and the weights together, the way pf builds its pool.
     */
    let html = '<table class="table table-condensed table-striped"><thead><tr>'
             + '<th>{{ lang._("Provider") }}</th>'
             + '<th>{{ lang._("Share of new connections") }}</th>'
             + '<th>{{ lang._("Gateway") }}</th>'
             + '<th>{{ lang._("Remaining") }}</th><th>{{ lang._("Days to renewal") }}</th>'
             + '<th>{{ lang._("Headroom per day") }}</th>'
             + '<th>{{ lang._("Weight now") }}</th><th>{{ lang._("Weight wanted") }}</th>'
             + '</tr></thead><tbody>';
    for (const row of rows) {
        /*
         * Say plainly when a weight is not being consulted. It is still kept current
         * on purpose — it is the ratio that takes effect the moment a drain releases,
         * so holding the right value there is what makes the handover clean — but a
         * number that is not in force must not be displayed as though it were.
         */
        const inert = row.weight_in_effect === false;
        const move = row.weight === row.current_weight
            ? '<b>' + row.weight + '</b>'
            : '<b>' + row.weight + '</b> <span class="wq-pill wq-pill-warn">'
              + esc('{{ lang._("change") }}') + '</span>';
        const inertNote = inert
            ? '<br><small class="wq-pill" title="'
              + esc('{{ lang._("This gateway is in a lower tier, so its weight is not consulted at all. It is kept current because it is the ratio that applies the moment the concentration is released.") }}')
              + '">' + esc('{{ lang._("not in effect") }}') + '</small>'
            : '';
        const share = Number(row.share_percent || 0);
        const shareCell = '<b style="font-size:15px">' + share.toFixed(share < 10 ? 1 : 0) + '%</b>'
             +  '<div class="bar" style="margin-top:5px;max-width:120px;height:8px;'
             +  'background:#e7edf2;border-radius:8px;overflow:hidden">'
             +  '<i style="display:block;height:100%;border-radius:8px;width:' + share + '%;'
             +  'background:' + (share > 0 ? '#1677a8' : 'transparent') + '"></i></div>'
             +  (share === 0 ? '<small class="wq-muted">'
                    + esc('{{ lang._("standby — takes over if the primary drops") }}')
                    + '</small>' : '');
        html += '<tr><td><b>' + esc(row.name) + '</b><br><small class="wq-muted">'
             +  esc(row.logical_interface) + '</small>'
             +  (row.excluded ? '<br><small class="wq-pill wq-pill-warn" title="'
                    + esc(row.excluded_reason) + '">' + esc('{{ lang._("excluded by the guardrail") }}')
                    + '</small>' : '')
             +  '</td><td>' + shareCell + '</td>'
             +  '<td>' + esc(row.gateway || '—') + '</td>'
             +  '<td>' + gb(row.remaining) + '</td><td>' + esc(row.days_left) + '</td>'
             +  '<td>' + gb(row.urgency) + '{{ lang._("/day") }}</td>'
             +  '<td>' + (inert ? '<span class="wq-muted">' + esc(row.current_weight) + '</span>'
                                    : esc(row.current_weight)) + inertNote + '</td>'
             +  '<td>' + (row.excluded ? '<b>1</b>' : move)
             +  ((data.drain || {}).engaged
                    ? (row.name === data.drain.target
                        ? ' <span class="wq-pill">' + esc('{{ lang._("carrying all") }}') + '</span>'
                        : ' <span class="wq-pill wq-pill-warn">' + esc('{{ lang._("failover") }}') + '</span>')
                    : '')
             +  '</td></tr>';
    }
    $('#balanceTable').html(html + '</tbody></table>');
}
function saveBalance() {
    $('#saveBalance').prop('disabled', true);
    ajaxCall('/api/wanquota/balance/set', {
        enabled: $('#balanceEnabled').is(':checked') ? 1 : 0,
        dry_run: $('#balanceDryRun').is(':checked') ? 1 : 0,
        group: $('#balanceGroup').val() || '',
        mode: $('#balanceMode').val(),
        max_weight: $('#balanceMaxWeight').val(),
    }, function(result) {
        $('#saveBalance').prop('disabled', false);
        if (!result || result.status !== 'ok') {
            $('#balanceStatus').html('<div class="alert alert-danger">'
                + ((result && result.errors) || [(result && result.error) || 'Save failed'])
                    .map(esc).join('<br>') + '</div>');
            return;
        }
        refreshBalance();
    });
}
function actOnBalance(endpoint, working) {
    $('#balanceStatus').html('<div class="alert alert-info">' + esc(working) + '</div>');
    ajaxCall('/api/wanquota/balance/' + endpoint, {}, function(result) {
        if (!result || result.status !== 'ok') {
            $('#balanceStatus').html('<div class="alert alert-danger">'
                + esc((result && result.error) || '{{ lang._("The gateway weights were not changed") }}')
                + '</div>');
            return;
        }
        refreshBalance();
    });
}
function filterDeviceLimits() {
    const query = String($('#deviceLimitSearch').val() || '').toLowerCase().trim();
    let shown = 0;
    $('#deviceLimitTable tbody tr').each(function() {
        const selected = $(this).find('.dev-on').is(':checked');
        const match = !query || String($(this).data('search')).includes(query) || selected;
        $(this).toggle(match);
        if (match) shown++;
    });
    const total = $('#deviceLimitTable tbody tr').length;
    $('#deviceLimitCount').text(query ? shown + ' / ' + total : total + ' {{ lang._("devices") }}');
}
function saveDeviceLimits() {
    const limits = [];
    $('#deviceLimitTable tbody tr').each(function() {
        if (!$(this).find('.dev-on').is(':checked')) return;
        limits.push({
            device: $(this).data('device'),
            mbit: $(this).find('.dev-down').val(),
            upload_mbit: $(this).find('.dev-up').val(),
        });
    });
    $('#deviceLimitStatus').html('<div class="alert alert-info">' + esc('Applying…') + '</div>');
    $('#saveDeviceLimits').prop('disabled', true);
    ajaxCall('/api/wanquota/limits/setDevices', {
        enabled: $('#limitEnabled').is(':checked') ? 1 : 0,
        dry_run: $('#limitDryRun').is(':checked') ? 1 : 0,
        limits: limits,
    }, function(result) {
        $('#saveDeviceLimits').prop('disabled', false);
        if (result.status !== 'ok') {
            $('#deviceLimitStatus').html('<div class="alert alert-danger">'
                + (result.errors || [result.error || 'Save failed']).map(esc).join('<br>') + '</div>');
            return;
        }
        $('#deviceLimitStatus').html('<div class="alert alert-success">' + esc(result.dry_run
            ? '{{ lang._("Saved. Dry run is on, so nothing is being shaped yet.") }}'
            : '{{ lang._("Saved and applied.") }}') + '</div>');
        refreshDeviceLimits();
        loadSettings();
    });
}
function refreshDeviceLimits() { ajaxCall('/api/wanquota/limits/devices', {}, renderDeviceLimits); }

/*
 * Show what the running rules have matched. A limit can be accepted, saved and
 * reported as applied while shaping nothing, and the byte counters are the only
 * direct evidence either way. Zero bytes on a rule whose traffic has been flowing
 * means that limit is not working.
 */
/* Bytes at whatever scale they actually are: 640 bytes is not "0.000 GB". */
function bytesLabel(bytes) {
    const value = Number(bytes) || 0;
    const units = [['GB', 1e9], ['MB', 1e6], ['kB', 1e3]];
    for (const [name, size] of units) {
        if (value >= size) return (value / size).toFixed(value / size < 10 ? 2 : 1) + ' ' + name;
    }
    return value + ' B';
}
function renderLimitVerify(data) {
    $('#verifyLimits').prop('disabled', false);
    if (data.status !== 'ok') {
        $('#limitVerify').html('<div class="alert alert-danger">'
            + esc(data.error || 'Could not read the running rules') + '</div>');
        return;
    }
    const rules = data.rules || [];
    if (!rules.length) {
        $('#limitVerify').html('<div class="alert alert-info">'
            + esc('No shaper rules are installed, so nothing is being limited.') + '</div>');
        return;
    }
    const kinds = {
        'service': '{{ lang._("service") }}',
        'device-download': '{{ lang._("download") }}',
        'device-upload': '{{ lang._("upload") }}',
    };
    /*
     * Applying reloads the shaper and resets every counter, so a zero straight after
     * a save means "no traffic yet", not "not working". Marking those rows as a
     * problem is how this table came to read as every limit being dead.
     */
    const settling = data.settling === true;
    let html = '';
    if (settling) {
        html += '<div class="alert alert-info">'
             + esc('Rules were installed ' + data.installed_seconds_ago
                   + ' seconds ago and the counters restart with them, so a rule showing '
                   + 'nothing here has simply had no traffic yet.') + '</div>';
    }
    html += '<div class="wq-table-wrap"><table class="table table-condensed table-striped">'
         +  '<thead><tr><th>{{ lang._("Limit") }}</th><th>{{ lang._("Kind") }}</th>'
         +  '<th>{{ lang._("Matches") }}</th><th>{{ lang._("Packets") }}</th>'
         +  '<th>{{ lang._("Matched") }}</th></tr></thead><tbody>';
    for (const rule of rules) {
        const idle = rule.bytes === 0;
        html += '<tr' + (idle && !settling ? ' class="danger"' : '') + '>'
             +  '<td><b>' + esc(rule.label || rule.pipe) + '</b>'
             +  '<br><small class="wq-muted">' + esc('pipe ' + rule.pipe) + '</small></td>'
             +  '<td>' + esc(kinds[rule.kind] || rule.kind) + '</td>'
             +  '<td><code>' + esc(rule.match) + '</code></td>'
             +  '<td>' + esc(rule.packets.toLocaleString()) + '</td>'
             +  '<td>' + (idle
                    ? '<span class="wq-pill' + (settling ? '' : ' wq-pill-warn') + '">'
                      + esc(settling ? 'nothing yet' : 'nothing') + '</span>'
                    : esc(bytesLabel(rule.bytes))) + '</td></tr>';
    }
    html += '</tbody></table></div><p class="wq-muted">' + esc(data.note || '') + '</p>';
    $('#limitVerify').html(html);
}
function verifyLimits() {
    $('#verifyLimits').prop('disabled', true);
    $('#limitVerify').html('<div class="alert alert-info">' + esc('Reading rules…') + '</div>');
    ajaxCall('/api/wanquota/limits/verify', {}, renderLimitVerify);
}

function renderIntelligence(data){currentIntelligenceData=data;if(/^#[0-9a-f]{6}$/i.test(data?.settings?.accent||''))document.querySelector('.wq-shell').style.setProperty('--wq-blue',data.settings.accent);$('#intelligenceCards').html(intelligenceCards(data));renderApps(data);$('#intelligenceDetails').html(intelligenceDetails(data));const groups=data.groups||[],categories=data.categories||[],providers=data?.summary?.providers||[],archives=data.archives||[];$('#overrideProvider').html(providers.map(x=>`<option value="${esc(x.name)}">${esc(x.name)}</option>`).join(''));makeChart('groupChart',{type:'bar',data:{labels:groups.map(x=>x.name),datasets:[{label:'Usage GB',data:groups.map(x=>x.total/1e9),backgroundColor:data?.settings?.accent||'#3b82f6'},{label:'Budget GB',data:groups.map(x=>x.budget?x.budget/1e9:null),backgroundColor:'rgba(128,128,128,.28)'}]},options:chartOptions(true)});renderCategoryBreakdown(data);const qualityOptions=chartOptions(false);qualityOptions.scales.y1={beginAtZero:true,position:'right',grid:{drawOnChartArea:false},title:{display:true,text:'Cycle usage GB'}};makeChart('qualityChart',{type:'bar',data:{labels:providers.map(x=>x.name),datasets:[{label:'Latency ms',data:providers.map(x=>x.quality?.latency||0),backgroundColor:'#06b6d4'},{label:'Loss %',data:providers.map(x=>x.quality?.loss||0),backgroundColor:'#ef4444'},{type:'line',label:'Cycle usage GB',data:providers.map(x=>x.used/1e9),borderColor:'#8b5cf6',backgroundColor:'#8b5cf6',yAxisID:'y1',tension:.25}]},options:qualityOptions});makeChart('cycleChart',{type:'bar',data:{labels:archives.map(x=>x.provider+' '+x.start).slice(0,12),datasets:[{label:'Used GB',data:archives.map(x=>x.used/1e9).slice(0,12),backgroundColor:'#8b5cf6'},{label:'Unused GB',data:archives.map(x=>Math.max(0,x.quota-x.used)/1e9).slice(0,12),backgroundColor:'rgba(128,128,128,.25)'}]},options:chartOptions(false)});filterIntelligence();}
function refreshIntelligence(){const period=$('#intelligencePeriod').val();ajaxCall('/api/wanquota/report/intelligence_'+period,{},renderIntelligence);}
function filterIntelligence(){const query=String($('#intelligenceSearch').val()||'').toLowerCase();$('#intelligence [data-filter]').each(function(){$(this).toggle(!query||String($(this).data('filter')).includes(query));});}
function wanTable(providers) {
    if (!providers || !providers.length) return '<div class="alert alert-info">No per-WAN download data is available.</div>';
    let html = '<table class="table table-striped"><thead><tr><th>{{ lang._('Provider') }}</th><th>{{ lang._('Attributed flow total') }}</th><th>{{ lang._('Top devices') }}</th><th>{{ lang._('Top domains') }}</th><th>{{ lang._('Direction split') }}</th></tr></thead><tbody>';
    for (const provider of providers) {
        const devices = (provider.devices || []).slice(0, 5).map(item => `<a href="#" class="wq-drill" data-drill="device" data-value='${esc(item.ip)}'>${esc(item.name)}</a> (${gb(item.total)})`).join('<br>') || '—';
        const domains = (provider.domains || []).slice(0, 5).map(item => `<a href="#" class="wq-drill" data-drill="domain" data-value='${esc(item.domain)}'>${esc(item.domain)}</a> (${gb(item.total)})`).join('<br>') || '—';
        html += `<tr><td><a href="#" class="wq-drill" data-drill="provider" data-value='${esc(provider.name)}' title="Rank every device on this WAN"><b>${esc(provider.name)}</b></a><br><small>${esc(provider.logical_interface)} → ${esc(provider.interface)}</small></td><td><b>${gb(provider.total)}</b></td><td>${devices}</td><td>${domains}</td><td><span class="text-muted">Not attributable</span><br><small>${esc(provider.direction_attribution)}</small></td></tr>`;
    }
    return html + '</tbody></table>';
}
function matrixTable(rows) {
    if (!rows || !rows.length) return '<div class="alert alert-info">No attributed device/domain flows match this selection.</div>';
    let html = '<table class="table table-striped"><thead><tr><th>{{ lang._('Device') }}</th><th>{{ lang._('Domain') }}</th><th>{{ lang._('Attributed total') }}</th></tr></thead><tbody>';
    for (const row of rows.slice(0, 100)) html += `<tr><td><b>${esc(row.name)}</b><br><small>${esc(row.device)}</small></td><td>${esc(row.domain)}</td><td><b>${gb(row.total)}</b></td></tr>`;
    return html + '</tbody></table>';
}
function shareBar(fraction, color) {
    const pct = Math.max(0, Math.min(100, fraction * 100));
    return `<div class="wq-share"><span style="width:${pct.toFixed(1)}%;background:${color}"></span></div>`;
}
function drillHeader(title, subtitle, metric, note) {
    return `<div class="wq-drill-head"><div><div class="wq-muted">${esc(subtitle)}</div><h3 style="margin:2px 0">${esc(title)}</h3></div><div class="wq-drill-metric"><div class="wq-metric">${metric}</div><div class="wq-muted">${note}</div></div></div>`;
}
function providerBreakdown(kind, value) {
    const providers = (currentConsumerData || {}).providers || [];
    const found = [];
    for (const provider of providers) {
        const list = kind === 'device' ? (provider.devices || []) : (provider.domains || []);
        const hit = list.find(row => (kind === 'device' ? row.ip : row.domain) === value);
        if (hit) found.push({name: provider.name, interface: provider.interface, total: hit.total});
    }
    if (!found.length) return '';
    const cells = found.map(item => `<b>${esc(item.name)}</b> ${gb(item.total)} <small class="wq-muted">(${esc(item.interface)})</small>`).join(' · ');
    return `<div class="wq-muted" style="margin-bottom:10px">Seen on: ${cells}</div>`;
}
function devicePanel(deviceIp) {
    const data = currentConsumerData || {};
    const rows = (data.device_domains || []).filter(row => row.device === deviceIp)
        .sort((a, b) => b.total - a.total);
    const attribution = (data.device_attribution || []).find(item => item.device === deviceIp);
    const host = (data.hosts || []).find(item => item.ip === deviceIp);
    const viaProvider = (data.providers || []).flatMap(p => p.devices || []).find(row => row.ip === deviceIp);
    const label = (rows[0] && rows[0].name) || (host && host.name) || (viaProvider && viaProvider.name) || deviceIp;
    const external = attribution ? attribution.external : rows.reduce((sum, r) => sum + r.total, 0);
    const covered = attribution ? attribution.attributed : rows.reduce((sum, r) => sum + r.total, 0);
    const pct = attribution ? Number(attribution.coverage_percent || 0) : 0;
    let html = drillHeader(label, deviceIp + ' · sites this device used',
        gb(external), 'external traffic seen in flows');
    if (host) {
        html += `<div class="wq-muted" style="margin-bottom:8px">Device total from ntopng: <b>${gb(host.total)}</b> (${gb(host.download)} down · ${gb(host.upload)} up). That counts all traffic; the sites below are attributed from external flows only.</div>`;
    }
    html += providerBreakdown('device', deviceIp);
    if (attribution && attribution.likely_unattributable) {
        html += `<div class="alert alert-warning" style="margin-bottom:10px"><b>${esc(label)} moved ${gb(attribution.external)} that mostly cannot be resolved to a site</b> (${pct.toFixed(1)}% attributed).<br><small>That pattern is what encrypted DNS (DoH/DoT), a VPN tunnel, or ECH looks like from the firewall. The traffic is real and counted against your quota; only the destination names are hidden.</small></div>`;
    }
    if (!rows.length) {
        return html + '<div class="alert alert-info">No site could be attributed to this device for this period. Its traffic may be encrypted DNS, a VPN, or addresses with no recent DNS answer.</div>';
    }
    const top = rows[0].total || 1;
    html += '<table class="table table-striped"><thead><tr><th>{{ lang._('Site') }}</th><th style="width:32%">{{ lang._('Share of attributed') }}</th><th>{{ lang._('Traffic') }}</th></tr></thead><tbody>';
    for (const row of rows) {
        html += `<tr><td><a href="#" class="wq-drill" data-drill="domain" data-value='${esc(row.domain)}'>${esc(row.domain)}</a></td><td>${shareBar(row.total / top, '#8b5cf6')}</td><td><b>${gb(row.total)}</b></td></tr>`;
    }
    if (attribution && attribution.unattributed > 0) {
        html += `<tr class="wq-unattributed"><td><i>Unattributed</i></td><td>${shareBar(attribution.unattributed / top, 'rgba(128,128,128,.45)')}</td><td><b>${gb(attribution.unattributed)}</b></td></tr>`;
    }
    html += '</tbody></table>';
    html += `<div class="wq-muted"><b>${gb(covered)}</b> of <b>${gb(external)}</b> external traffic attributed (${pct.toFixed(1)}%). Encrypted DNS, VPNs, ECH, and shared CDN addresses stay unattributed.</div>`;
    return html;
}
function domainPanel(domain) {
    const data = currentConsumerData || {};
    const rows = (data.device_domains || []).filter(row => row.domain === domain)
        .sort((a, b) => b.total - a.total);
    const summary = (data.domains || []).find(item => item.domain === domain);
    const total = rows.reduce((sum, r) => sum + r.total, 0);
    let html = drillHeader(domain, 'devices that used this site', gb(summary ? summary.total : total),
        summary ? `${summary.ip_count} observed IP(s)` : 'attributed traffic');
    html += providerBreakdown('domain', domain);
    if (!rows.length) {
        return html + '<div class="alert alert-info">No LAN device could be attributed to this site for this period. It may only appear in per-WAN download flows, where the internal address is not retained.</div>';
    }
    const top = rows[0].total || 1;
    html += '<table class="table table-striped"><thead><tr><th>{{ lang._('Device') }}</th><th style="width:32%">{{ lang._('Share') }}</th><th>{{ lang._('Traffic') }}</th></tr></thead><tbody>';
    for (const row of rows) {
        html += `<tr><td><a href="#" class="wq-drill" data-drill="device" data-value='${esc(row.device)}'><b>${esc(row.name)}</b></a><br><small>${esc(row.device)}</small></td><td>${shareBar(row.total / top, '#3b82f6')}</td><td><b>${gb(row.total)}</b></td></tr>`;
    }
    return html + '</tbody></table>';
}
function refreshMatrix() {
    if (!currentConsumerData) return;
    const device = $('#drillDevice').val(), domain = $('#drillDomain').val();
    $('#drillClear').toggle(Boolean(device || domain));
    if (device && !domain) { $('#deviceDomainMatrix').html(devicePanel(device)); return; }
    if (domain && !device) { $('#deviceDomainMatrix').html(domainPanel(domain)); return; }
    const rows = (currentConsumerData.device_domains || []).filter(row => (!device || row.device === device) && (!domain || row.domain === domain));
    $('#deviceDomainMatrix').html(matrixTable(rows));
}
/*
 * Every device on one WAN, ranked.
 *
 * The per-WAN table shows a provider's five busiest devices in a single cell, which
 * answers "who is on this gateway" only if the answer is short. This ranks all of
 * them with their share, so the question "which device is eating this gateway" has a
 * real answer. The data is already in the consumers report, so opening this costs
 * nothing.
 */
/*
 * A WAN name is clickable from the Summary and Intelligence cards as well as the
 * per-WAN table, but the ranking lives on the Consumers tab and is built from the
 * consumers report. Opening from elsewhere therefore switches tab and, if that
 * report has not been fetched yet, fetches it before drilling — otherwise the panel
 * would report "no attributed traffic" purely because nothing had loaded.
 */
function openProvider(name, pane) {
    /*
     * The ranking is built from the consumers report, so it is fetched first if it has
     * not loaded — otherwise the panel would report no attributed traffic purely
     * because nothing had been fetched. The view itself opens wherever the reader was.
     */
    const show = function () {
        openDrill('provider', name, function (value, container) {
            providerDrill(value, container);
        }, pane);
    };
    if (currentConsumerData) { show(); return; }
    ajaxCall('/api/wanquota/report/consumers_' + $('#consumerPeriod').val(), {}, function(data) {
        currentConsumerData = data;
        show();
    });
}
function providerDrill(name, container) {
    const provider = (currentConsumerData?.providers || [])
        .find(item => String(item.name) === String(name));
    if (!provider) {
        $(container || '#consumersDetail').html('<div class="alert alert-info">'
            + esc('No attributed traffic is recorded for that WAN in this period.') + '</div>');
        return;
    }
    const devices = (provider.devices || []).slice();
    devices.sort((a, b) => (b.total || 0) - (a.total || 0));
    const attributed = devices.reduce((sum, item) => sum + (item.total || 0), 0);
    let html = drillBackBar('provider')
             + '<h3>' + esc(provider.name) + ' — ' + esc('devices by attributed traffic') + '</h3>'
             + '<div class="wq-muted" style="margin-bottom:8px">'
             + esc(provider.logical_interface + ' → ' + provider.interface
                   + ' · ' + gb(provider.total) + ' attributed in this period') + '</div>';
    if (!devices.length) {
        $(container || '#consumersDetail').html(html + '<div class="alert alert-info">'
            + esc('No device on this WAN has attributable flow data.') + '</div>');
        return;
    }
    html += '<table class="table table-condensed table-striped"><thead><tr>'
         +  '<th>#</th><th>{{ lang._("Device") }}</th><th>{{ lang._("Attributed") }}</th>'
         +  '<th>{{ lang._("Share of this WAN") }}</th></tr></thead><tbody>';
    devices.forEach(function(item, index) {
        const share = attributed ? (item.total || 0) / attributed * 100 : 0;
        html += '<tr><td>' + (index + 1) + '</td>'
             +  '<td><a href="#" class="wq-drill" data-drill="device" data-value=\'' + esc(item.ip) + '\'>'
             +  '<b>' + esc(item.name || item.ip) + '</b></a>'
             +  '<br><small class="wq-muted">' + esc(item.ip) + '</small></td>'
             +  '<td><b>' + esc(gb(item.total)) + '</b></td>'
             +  '<td>' + shareBar(share / 100, '#1677a8') + '<small>' + share.toFixed(1) + '%</small></td>'
             +  '</tr>';
    });
    html += '</tbody></table><p class="wq-muted">'
         +  esc('Ranking uses attributed flow totals, so a device using encrypted DNS or a '
               + 'VPN may be under-represented. Direction splits are not available per WAN.')
         +  '</p>';
    $(container || '#consumersDetail').html(html);
}
function renderDateDetail(date, container) {
    const el = $(container || '#dailyDetail');
    el.html(drillBackBar('date') + '<div class="alert alert-info"><i class="fa fa-spinner fa-spin"></i> '
        + esc('{{ lang._("Loading traffic details for") }}') + ' <b>' + esc(date) + '</b>...</div>');

    ajaxCall('/api/wanquota/report/consumers_date', {date: date}, function(data) {
        if (!data || data.status === 'failed') {
            el.html(drillBackBar('date') + '<div class="alert alert-danger"><i class="fa fa-exclamation-triangle"></i> '
                + esc(data?.error || '{{ lang._("Failed to load consumers for date") }}') + '</div>');
            return;
        }

        const totalExternal = data.domain_attribution?.total_external_bytes || 0;
        const totalAttributed = data.domain_attribution?.attributed_bytes || 0;
        const coveragePct = data.domain_attribution?.coverage_percent || 0;
        let hosts = data.hosts || [];
        const domains = data.domains || [];
        const deviceDomains = data.device_domains || [];
        const providers = data.providers || [];

        // Fallback: If ntopng host RRDs are empty for this historical date, reconstruct devices from NetFlow external attribution
        if (!hosts.length && data.device_attribution && data.device_attribution.length) {
            hosts = data.device_attribution.map(d => ({
                ip: d.device,
                name: d.name || d.device,
                download: null,
                upload: null,
                total: d.external || d.total || 0,
                mac: d.mac || ''
            }));
        }

        const hostTotal = hosts.reduce((sum, h) => sum + (h.total || 0), 0);
        const hasDirections = hosts.some(h => h.download !== null && h.download > 0);
        const hostDown = hasDirections ? hosts.reduce((sum, h) => sum + (h.download || 0), 0) : 0;
        const hostUp = hasDirections ? hosts.reduce((sum, h) => sum + (h.upload || 0), 0) : 0;
        const effectiveTotal = hostTotal || totalExternal || providers.reduce((sum, p) => sum + (p.total || 0), 0);

        let html = drillBackBar('date');
        html += drillHeader(date, '{{ lang._("Daily Bandwidth Breakdown") }}',
            gb(effectiveTotal),
            (hasDirections ? gb(hostDown) + ' down · ' + gb(hostUp) + ' up' : 'flow volume: ' + gb(totalExternal || effectiveTotal)));

        html += '<div class="row" style="margin-bottom:18px">'
             +  '<div class="col-md-3 col-sm-6"><div class="wq-card" style="margin-bottom:10px">'
             +  '<div class="wq-muted"><i class="fa fa-calendar-check-o text-primary"></i> {{ lang._("Total Daily Traffic") }}</div>'
             +  '<div class="wq-metric text-primary">' + gb(effectiveTotal) + '</div>'
             +  '<div class="wq-muted">' + (hostTotal ? gb(hostDown) + ' {{ lang._("down") }} · ' + gb(hostUp) + ' {{ lang._("up") }}' : 'External NetFlow volume') + '</div>'
             +  '</div></div>'
             +  '<div class="col-md-3 col-sm-6"><div class="wq-card" style="margin-bottom:10px">'
             +  '<div class="wq-muted"><i class="fa fa-laptop text-info"></i> {{ lang._("Active Client Devices") }}</div>'
             +  '<div class="wq-metric">' + hosts.length + '</div>'
             +  '<div class="wq-muted">{{ lang._("LAN devices active on this date") }}</div>'
             +  '</div></div>'
             +  '<div class="col-md-3 col-sm-6"><div class="wq-card" style="margin-bottom:10px">'
             +  '<div class="wq-muted"><i class="fa fa-globe text-success"></i> {{ lang._("Attributed Domains") }}</div>'
             +  '<div class="wq-metric text-success">' + domains.length + '</div>'
             +  '<div class="wq-muted">' + gb(totalAttributed) + ' {{ lang._("attributed") }}</div>'
             +  '</div></div>'
             +  '<div class="col-md-3 col-sm-6"><div class="wq-card" style="margin-bottom:10px">'
             +  '<div class="wq-muted"><i class="fa fa-shield text-warning"></i> {{ lang._("DNS Attribution Coverage") }}</div>'
             +  '<div class="wq-metric ' + (coveragePct >= 70 ? 'text-success' : 'text-warning') + '">' + coveragePct.toFixed(1) + '%</div>'
             +  '<div class="wq-muted">' + gb(totalExternal) + ' {{ lang._("external flows") }}</div>'
             +  '</div></div>'
             +  '</div>';

        if (providers.length) {
            html += '<div class="wq-card" style="margin-bottom:18px">'
                 +  '<div class="wq-card-head"><h3><i class="fa fa-exchange text-info"></i> {{ lang._("WAN Gateways Active on this Date") }}</h3></div>'
                 +  '<table class="table table-hover table-condensed table-striped"><thead><tr>'
                 +  '<th>{{ lang._("WAN Provider") }}</th><th>{{ lang._("Interface Mapping") }}</th>'
                 +  '<th>{{ lang._("Attributed Traffic") }}</th><th>{{ lang._("Top LAN Consumers on Gateway") }}</th>'
                 +  '</tr></thead><tbody>';
            for (const p of providers) {
                const devSummary = (p.devices || []).slice(0, 5).map(d =>
                    `<a href="#" class="wq-drill" data-drill="device" data-value="${esc(d.ip)}"><b>${esc(d.name || d.ip)}</b></a> <span class="badge" style="background:#3b82f618;color:#3b82f6;font-size:10px">${gb(d.total)}</span>`
                ).join(' &nbsp;·&nbsp; ') || '—';
                html += `<tr><td><b>${esc(p.name)}</b></td><td><code>${esc(p.logical_interface)}</code> → <code>${esc(p.interface)}</code></td><td><b>${gb(p.total)}</b></td><td>${devSummary}</td></tr>`;
            }
            html += '</tbody></table></div>';
        }

        html += '<div class="row"><div class="col-md-6">'
             +  '<div class="wq-card" style="margin-bottom:18px">'
             +  '<div class="wq-card-head"><h3><i class="fa fa-laptop text-primary"></i> {{ lang._("Top Client Devices on this Date") }}</h3>'
             +  '<span class="badge">' + hosts.length + ' {{ lang._("devices") }}</span></div>';
        if (!hosts.length) {
            html += '<div class="alert alert-info">{{ lang._("No client traffic recorded for this date.") }}</div>';
        } else {
            const topHost = hosts[0]?.total || 1;
            html += '<table class="table table-hover table-condensed table-striped"><thead><tr>'
                 +  '<th style="width:36px">#</th><th>{{ lang._("Device") }}</th>'
                 +  '<th style="width:26%">{{ lang._("Share") }}</th>'
                 +  '<th>{{ lang._("Down / Up") }}</th><th>{{ lang._("Total") }}</th>'
                 +  '</tr></thead><tbody>';
            hosts.forEach((h, idx) => {
                const share = (h.total || 0) / (hostTotal || topHost);
                html += `<tr>`
                     +  `<td><small class="wq-muted">${idx + 1}</small></td>`
                     +  `<td><a href="#" class="wq-drill" data-drill="device" data-value="${esc(h.ip)}" title="{{ lang._("Inspect live sessions for this device") }}"><b>${esc(h.name || h.ip)}</b></a><br><small class="wq-muted">${esc(h.ip)}</small></td>`
                     +  `<td>${shareBar(share, '#3b82f6')}<small class="wq-muted">${(share * 100).toFixed(1)}%</small></td>`
                     +  `<td><small>${(h.download !== null && h.upload !== null) ? gb(h.download) + ' ↓<br>' + gb(h.upload) + ' ↑' : '<span class="wq-muted">combined</span>'}</small></td>`
                     +  `<td><b>${gb(h.total)}</b></td>`
                     +  `</tr>`;
            });
            html += '</tbody></table>';
        }
        html += '</div></div>';

        html += '<div class="col-md-6">'
             +  '<div class="wq-card" style="margin-bottom:18px">'
             +  '<div class="wq-card-head"><h3><i class="fa fa-globe text-info"></i> {{ lang._("Top Attributed Sites / Domains") }}</h3>'
             +  '<span class="badge">' + domains.length + ' {{ lang._("domains") }}</span></div>';
        if (!domains.length) {
            html += '<div class="alert alert-info">{{ lang._("No domain traffic was attributed from DNS flows on this date.") }}</div>';
        } else {
            const topDom = domains[0]?.total || 1;
            html += '<table class="table table-hover table-condensed table-striped"><thead><tr>'
                 +  '<th style="width:36px">#</th><th>{{ lang._("Domain / Destination") }}</th>'
                 +  '<th style="width:26%">{{ lang._("Share") }}</th>'
                 +  '<th>{{ lang._("IPs") }}</th><th>{{ lang._("Total") }}</th>'
                 +  '</tr></thead><tbody>';
            domains.forEach((d, idx) => {
                const share = (d.total || 0) / topDom;
                html += `<tr>`
                     +  `<td><small class="wq-muted">${idx + 1}</small></td>`
                     +  `<td><a href="#" class="wq-drill" data-drill="domain" data-value="${esc(d.domain)}" title="{{ lang._("Show devices using this site") }}"><b>${esc(d.domain)}</b></a></td>`
                     +  `<td>${shareBar(share, '#8b5cf6')}<small class="wq-muted">${(share * 100).toFixed(1)}%</small></td>`
                     +  `<td><span class="badge">${d.ip_count || 1}</span></td>`
                     +  `<td><b>${gb(d.total)}</b></td>`
                     +  `</tr>`;
            });
            html += '</tbody></table>';
        }
        html += '</div></div></div>';

        if (deviceDomains.length) {
            html += '<div class="wq-card" style="margin-bottom:18px">'
                 +  '<div class="wq-section-title"><h3 style="margin:0"><i class="fa fa-table text-primary"></i> {{ lang._("Device-to-Site Activity Matrix on this Date") }}</h3>'
                 +  '<small class="wq-muted">' + deviceDomains.length + ' {{ lang._("attributed client-to-service flows recorded") }}</small></div>'
                 +  '<div class="wq-toolbar" style="margin-bottom:12px">'
                 +  '<input type="text" id="dateMatrixFilter" class="form-control input-sm" style="max-width:280px" placeholder="{{ lang._("Filter device or domain...") }}">'
                 +  '</div>'
                 +  '<table class="table table-hover table-condensed table-striped" id="dateMatrixTable"><thead><tr>'
                 +  '<th>{{ lang._("Client Device") }}</th><th>{{ lang._("Domain / Service Destination") }}</th>'
                 +  '<th>{{ lang._("Attributed Total") }}</th>'
                 +  '</tr></thead><tbody>';
            for (const row of deviceDomains.slice(0, 100)) {
                html += `<tr data-filter="${esc((row.name + ' ' + row.device + ' ' + row.domain).toLowerCase())}">`
                     +  `<td><a href="#" class="wq-drill" data-drill="device" data-value="${esc(row.device)}"><b>${esc(row.name)}</b></a> <small class="wq-muted">(${esc(row.device)})</small></td>`
                     +  `<td><a href="#" class="wq-drill" data-drill="domain" data-value="${esc(row.domain)}">${esc(row.domain)}</a></td>`
                     +  `<td><b>${gb(row.total)}</b></td>`
                     +  `</tr>`;
            }
            html += '</tbody></table>';
            if (deviceDomains.length > 100) {
                html += '<small class="wq-muted">{{ lang._("Showing top 100 flows for this date.") }}</small>';
            }
            html += '</div>';
        }

        el.html(html);

        // Bind in-page filter for the matrix table
        $('#dateMatrixFilter').on('keyup', function() {
            const q = $(this).val().toLowerCase().trim();
            $('#dateMatrixTable tbody tr').each(function() {
                const match = !q || ($(this).data('filter') || '').indexOf(q) !== -1;
                $(this).toggle(match);
            });
        });
    });
}
/*
 * One drill-down mechanism for the whole page.
 *
 * A drill-down is a place you go to and come back from, so it replaces the overview it
 * was opened from and offers a way back — rather than appearing below the fold and
 * leaving the reader to notice a filter changed and scroll to find it. Each pane holds
 * a .wq-overview and a .wq-detail; opening one swaps them.
 *
 * The address bar records it as #<tab>/<kind>/<value>, which is what makes the
 * browser's own back button work. Without that, an in-page back button is the only way
 * out and the browser's takes the reader off the page entirely.
 */
const DRILL_VIEWS = {
    date: {pane: 'daily', title: '{{ lang._("Daily Breakdown") }}'},
    device: {pane: 'sessions', title: '{{ lang._("Device — live sessions") }}'},
    host: {pane: 'consumers', title: '{{ lang._("Device") }}'},
    domain: {pane: 'consumers', title: '{{ lang._("Site") }}'},
    provider: {pane: 'consumers', title: '{{ lang._("WAN") }}'},
    app: {pane: 'apps', title: '{{ lang._("Application") }}'},
    category: {pane: 'intelligence', title: '{{ lang._("Category") }}'},
};
const PANE_DETAIL = {sessions: '#sessionDetail', consumers: '#consumersDetail',
                     apps: '#appsDetail', intelligence: '#intelligenceDetail',
                     summary: '#summaryDetail', daily: '#dailyDetail'};
const PANE_OVERVIEW = {sessions: '#sessionOverview', consumers: '#consumersOverview',
                       apps: '#appsOverview', intelligence: '#intelligenceOverview',
                       summary: '#summaryOverview', daily: '#dailyOverview'};
let activeDrill = null;
/* Set while the hash is being written, so reacting to our own change does not loop. */
let drillHashLock = false;

function drillBackBar(kind) {
    const view = DRILL_VIEWS[kind] || {title: ''};
    return '<div style="margin-bottom:10px">'
         + '<button class="btn btn-default wq-drill-back" type="button">'
         + '<i class="fa fa-arrow-left"></i> ' + esc('{{ lang._("Back") }}') + '</button>'
         + ' <small class="wq-muted">' + esc(view.title) + '</small></div>';
}
function setDrillHash(value) {
    drillHashLock = true;
    if (history && history.replaceState) {
        history.pushState(null, '', '#' + value);
    } else {
        window.location.hash = value;
    }
    setTimeout(function () { drillHashLock = false; }, 0);
}
function openDrill(kind, value, render, pane) {
    const view = DRILL_VIEWS[kind];
    if (!view) return;
    /*
     * Open it where it was started from when that pane can host a detail. A WAN clicked
     * on Summary used to move the reader to Consumers, which is the tab-switch the
     * drill-down was supposed to replace.
     */
    const target = (pane && PANE_DETAIL[pane]) ? pane : view.pane;
    activeDrill = {kind: kind, value: value, render: render, pane: target};
    $('a[href="#' + target + '"]').tab('show');
    $(PANE_OVERVIEW[target]).hide();
    $(PANE_DETAIL[target]).show();
    render(value, PANE_DETAIL[target]);
    setDrillHash(target + '/' + kind + '/' + encodeURIComponent(value));
    // The detail replaces the overview, so the reader is already at the top of it.
    window.scrollTo({top: 0, behavior: 'smooth'});
}
function closeDrill(keepHash) {
    if (!activeDrill) return;
    const pane = activeDrill.pane || DRILL_VIEWS[activeDrill.kind].pane;
    $(PANE_DETAIL[pane]).hide().empty();
    $(PANE_OVERVIEW[pane]).show();
    activeDrill = null;
    if (!keepHash) setDrillHash(pane);
}
/* Re-render the open drill after a refresh, so a live view keeps updating. */
function refreshDrill() {
    if (!activeDrill) return;
    const pane = activeDrill.pane || DRILL_VIEWS[activeDrill.kind].pane;
    activeDrill.render(activeDrill.value, PANE_DETAIL[pane]);
}
/*
 * The historical device and site views live on Consumers and are built from the
 * consumers report, so it is fetched first when it has not loaded.
 */
function openConsumerDrill(kind, value) {
    const show = function () {
        openDrill(kind, value, function (name, container) {
            $(container).html(drillBackBar(kind)
                + (kind === 'host' ? devicePanel(name) : domainPanel(name)));
        });
    };
    if (currentConsumerData) { show(); return; }
    ajaxCall('/api/wanquota/report/consumers_' + $('#consumerPeriod').val(), {}, function (data) {
        currentConsumerData = data;
        show();
    });
}
function openDrillByKind(kind, value) {
    if (kind === 'date') {
        openDrill('date', value, renderDateDetail, 'daily');
    } else if (kind === 'host' || kind === 'domain') {
        openConsumerDrill(kind, value);
    } else if (kind === 'device') {
        openDrill('device', value, renderDeviceDetail);
    } else if (kind === 'provider') {
        openDrill('provider', value, function (name, container) { providerDrill(name, container); });
    } else if (kind === 'app') {
        openDrill('app', value, function (name) { showApp(name); });
    } else if (kind === 'category') {
        openDrill('category', value, function (name) { showCategory(name); });
    }
}
function drillFromHash() {
    const raw = String(window.location.hash || '').replace(/^#/, '');
    const parts = raw.split('/');
    const tab = parts[0] ? '#' + parts[0] : '';
    if (tab) {
        const anchor = $('#maintabs a[href="' + tab + '"]');
        if (anchor.length) anchor.tab('show');
    }
    if (parts.length >= 3 && DRILL_VIEWS[parts[1]]) {
        openDrillByKind(parts[1], decodeURIComponent(parts.slice(2).join('/')));
    } else if (activeDrill) {
        closeDrill(true);
    }
}
function drillTo(kind, value) {
    if (kind === 'date') { openDrill('date', value, renderDateDetail, 'daily'); return; }
    if (kind === 'provider') { openProvider(value); return; }
    if (kind === 'provider-close') { closeDrill(); return; }
    /*
     * A device or a site opens its own view. This used to set the matrix selects and
     * scroll down to them, which left the reader hunting for what had changed and gave
     * them nothing to come back from. The selects remain for filtering by hand.
     */
    if (kind === 'device') { openConsumerDrill('host', value); return; }
    if (kind === 'domain') { openConsumerDrill('domain', value); return; }
}
function healthTable(data) {
    if (!data || !data.checks) return '<div class="alert alert-danger">Health report unavailable</div>';
    const version = data.plugin_version ? '<div class="wq-muted" style="margin-bottom:10px">os-wanquota ' + esc(data.plugin_version) + '</div>' : '';
    const labels = {ok: 'success', stale: 'warning', failed: 'danger', disabled: 'default'};
    const color = data.status === 'ok' ? '#10b981' : data.status === 'failed' ? '#ef4444' : '#f59e0b';
    // Version belongs where an operator looks when something is wrong.
    let html = `<div class="wq-hero" style="background:linear-gradient(135deg,#172033,${color})"><h2><span class="wq-health-dot" style="background:${color};box-shadow:0 0 12px ${color}"></span>Data health: ${esc(data.status).toUpperCase()}</h2><p>All reporting depends on fresh accounting sources · ${esc(data.generated_at)}</p></div><div class="wq-grid">`;
    for (const item of data.checks) { const c=item.status==='ok'?'#10b981':item.status==='failed'?'#ef4444':'#f59e0b'; html+=`<div class="wq-card"><h3><span class="wq-health-dot" style="background:${c}"></span>${esc(item.name)}</h3><div class="wq-metric" style="font-size:18px">${esc(item.status).toUpperCase()}</div><div class="wq-muted">${esc(item.detail)}</div></div>`; }
    html += '</div>';
    html = version + html;
    html += '<table class="table table-striped"><thead><tr><th>{{ lang._('Source') }}</th><th>{{ lang._('Status') }}</th><th>{{ lang._('Detail') }}</th><th>{{ lang._('Freshness') }}</th></tr></thead><tbody>';
    for (const item of data.checks) {
        const freshness = item.age_seconds == null ? '—' : item.age_seconds < 120 ? item.age_seconds + ' seconds' : Math.round(item.age_seconds / 60) + ' minutes';
        html += `<tr><td><b>${esc(item.name)}</b></td><td><span class="label label-${labels[item.status] || 'default'}">${esc(item.status)}</span></td><td>${esc(item.detail)}</td><td>${freshness}</td></tr>`;
    }
    return html + '</tbody></table>';
}
function refreshConsumers() {
    const period = $('#consumerPeriod').val();
    ajaxCall('/api/wanquota/report/consumers_' + period, {}, function(data) {
        currentConsumerData = data;
        renderConsumerCharts(data);
        $('#hostConsumers').html(consumerTable(data.hosts, 'name'));
        const rec = data.reconciliation;
        if (rec && rec.available) {
            $('#hostConsumers').append(`<div class="alert alert-info"><b>Reconciliation:</b> the WAN counter shows ${gb(rec.wan_counter)}; devices account for ${gb(rec.devices_total)}; the remaining ${gb(rec.remainder)} (${Number(rec.remainder_percent).toFixed(0)}%) is router traffic and flows not captured.${rec.outside_window?` A further ${gb(rec.outside_window)} was moved before the flow day starts and is not in these figures.`:''}<br><small>${esc(rec.note)}</small></div>`);
        }
        $('#domainConsumers').html(consumerTable(data.domains, 'domain'));
        const coverage = Number(data?.domain_attribution?.coverage_percent || 0).toFixed(1);
        $('#domainCoverage').html(`<div class="alert alert-info"><b>Domain attribution coverage: ${coverage}%</b><br><small>${esc(data?.domain_attribution?.method || '')}. Encrypted DNS, VPNs, ECH, shared CDN IPs, and uncached answers can remain unattributed.</small></div>`);
        $('#wanConsumers').html(wanTable(data.providers));
        // Union with the headline tables: a device with no attributed flow, or a
        // domain no longer in the capped matrix, is still clickable there and must
        // resolve to a panel rather than silently doing nothing.
        const deviceMap = new Map((data.hosts || []).map(row => [row.ip, row.name]));
        for (const row of data.device_domains || []) deviceMap.set(row.device, row.name);
        // Per-WAN rows come from provider-scope flows, which can name devices and
        // domains the LAN-scope matrix never saw. They are clickable too, so they
        // must resolve.
        for (const provider of data.providers || []) {
            for (const row of provider.devices || []) if (!deviceMap.has(row.ip)) deviceMap.set(row.ip, row.name);
        }
        const devices = [...deviceMap.entries()].sort((a, b) => String(a[1]).localeCompare(String(b[1])));
        const domains = [...new Set([
            ...(data.domains || []).map(row => row.domain),
            ...(data.device_domains || []).map(row => row.domain),
            ...(data.providers || []).flatMap(provider => (provider.domains || []).map(row => row.domain)),
        ])].sort();
        $('#drillDevice').html('<option value="">All devices</option>' + devices.map(item => `<option value="${esc(item[0])}">${esc(item[1])}</option>`).join(''));
        $('#drillDomain').html('<option value="">All domains</option>' + domains.map(item => `<option value="${esc(item)}">${esc(item)}</option>`).join(''));
        refreshMatrix();
    });
}
function refreshReports() {
    ajaxCall('/api/wanquota/report/summary', {}, function(data) { currentSummaryData = data; $('#summaryReport').html(summaryTable(data)); renderSummaryCharts(data); });
    ajaxCall('/api/wanquota/report/daily', {}, function(data) { $('#dailyReport').html(historyTable(data)); renderHistoryChart('dailyChart',data); });
    ajaxCall('/api/wanquota/report/monthly', {}, function(data) { $('#monthlyReport').html(historyTable(data)); renderHistoryChart('monthlyChart',data); });
    ajaxCall('/api/wanquota/report/health', {}, function(data) { $('#healthReport').html(healthTable(data)); });
}
/*
 * Sorting and filtering for every table, added once rather than per table.
 *
 * There are around thirty tables across these tabs and they are all built as HTML
 * strings by their own render functions. Wiring sort and filter into each would mean
 * thirty near-copies that drift apart, and any table added later would silently lack
 * both. So this attaches to whatever tables exist: header clicks are handled by one
 * delegated listener, and a MutationObserver enhances tables as they are rendered.
 *
 * The hard part is not the sort, it is knowing what a cell means. These tables hold
 * "12.34 GB", "5.2 Mbit/s", "88.9%", "3h05m", "2026-09-01" and plain names, all of
 * which sort wrongly as strings — "9 GB" above "10 GB", and so on. wqCellValue reads
 * the units. A cell can override it with data-sort when the text is not the truth.
 */
const WQ_UNITS = {b: 1, byte: 1, bytes: 1, kb: 1e3, mb: 1e6, gb: 1e9, tb: 1e12, pb: 1e15};
const WQ_RATE = {'': 1, k: 1e3, m: 1e6, g: 1e9};

function wqCellValue(cell) {
    if (cell.dataset && cell.dataset.sort !== undefined) {
        const explicit = parseFloat(cell.dataset.sort);
        return isNaN(explicit) ? String(cell.dataset.sort).toLowerCase() : explicit;
    }
    const text = String(cell.textContent || '').replace(/ /g, ' ').trim();
    if (!text || text === '—' || text === '-') return null;   // blanks sort last
    const plain = text.replace(/,/g, '');
    let match;
    // Bytes. Decimal multiples, because that is what the reports use throughout.
    if ((match = plain.match(/(-?\d+(?:\.\d+)?)\s*(bytes?|[kmgtp]?b)\b/i))) {
        return parseFloat(match[1]) * (WQ_UNITS[match[2].toLowerCase()] || 1);
    }
    // Rates.
    if ((match = plain.match(/(-?\d+(?:\.\d+)?)\s*([kmg])?(?:bit\/s|bps|b\/s)/i))) {
        return parseFloat(match[1]) * (WQ_RATE[(match[2] || '').toLowerCase()] || 1);
    }
    if ((match = plain.match(/(-?\d+(?:\.\d+)?)\s*%/))) return parseFloat(match[1]);
    // Durations, longest form first so 3h05m does not match the minutes rule.
    if ((match = plain.match(/(\d+)\s*h\s*(\d+)\s*m/i))) {
        return parseInt(match[1], 10) * 3600 + parseInt(match[2], 10) * 60;
    }
    if ((match = plain.match(/(\d+)\s*m\s*(\d+)\s*s/i))) {
        return parseInt(match[1], 10) * 60 + parseInt(match[2], 10);
    }
    if ((match = plain.match(/^(\d{4}-\d{2}-\d{2})/))) {
        const stamp = Date.parse(match[1]);
        if (!isNaN(stamp)) return stamp;
    }
    if (/^-?\d+(\.\d+)?$/.test(plain)) return parseFloat(plain);
    return text.toLowerCase();
}

function wqSortTable(table, index, direction) {
    const body = table.tBodies[0];
    if (!body) return;
    const rows = Array.prototype.slice.call(body.rows);
    /*
     * Rows that span the table are notes rather than data — "3 more that cannot be
     * limited", the unattributed remainder. Sorting them into the middle of the data
     * would turn an explanation into a mystery, so they are held at the bottom.
     */
    const data = rows.filter(row => row.cells.length > 1 && !row.classList.contains('wq-tnorows'));
    const pinned = rows.filter(row => data.indexOf(row) === -1);
    data.forEach((row, position) => { row.dataset.wqPos = position; });
    data.sort(function(a, b) {
        const left = wqCellValue(a.cells[index]);
        const right = wqCellValue(b.cells[index]);
        if (left === null && right === null) return 0;
        if (left === null) return 1;            // blanks last, both directions
        if (right === null) return -1;
        let order;
        if (typeof left === 'number' && typeof right === 'number') order = left - right;
        else order = String(left).localeCompare(String(right), undefined, {numeric: true});
        if (order === 0) return Number(a.dataset.wqPos) - Number(b.dataset.wqPos);
        return direction === 'asc' ? order : -order;
    });
    data.concat(pinned).forEach(row => body.appendChild(row));
}

/* Which way to sort first: largest first for figures, A-Z for names. */
function wqFirstDirection(table, index) {
    const body = table.tBodies[0];
    if (!body) return 'asc';
    for (const row of Array.prototype.slice.call(body.rows, 0, 5)) {
        const cell = row.cells[index];
        if (cell && typeof wqCellValue(cell) === 'number') return 'desc';
    }
    return 'asc';
}

function wqApplyFilter(table) {
    const box = table.wqFilterBox;
    const query = box ? String(box.value || '').toLowerCase().trim() : '';
    const body = table.tBodies[0];
    if (!body) return;
    let shown = 0;
    let total = 0;
    for (const row of Array.prototype.slice.call(body.rows)) {
        if (row.cells.length <= 1 || row.classList.contains('wq-tnorows')) continue;
        total++;
        const hit = !query || String(row.textContent || '').toLowerCase().includes(query);
        row.style.display = hit ? '' : 'none';
        if (hit) shown++;
    }
    if (table.wqCount) {
        table.wqCount.textContent = query ? shown + ' / ' + total : total + ' rows';
    }
}

function wqEnhanceTable(table) {
    if (!table || table.dataset.wqEnhanced === '1') return;
    if (table.classList.contains('wq-nosort')) return;
    table.dataset.wqEnhanced = '1';
    const head = table.tHead;
    if (head && head.rows.length) {
        for (const cell of Array.prototype.slice.call(head.rows[head.rows.length - 1].cells)) {
            /* A header that already owns its own sort link keeps it; the live sessions
               table sorts server-side data it holds in memory. */
            if (cell.querySelector('a.wq-session-sort')) continue;
            if (!String(cell.textContent || '').trim()) continue;
            cell.classList.add('wq-sortable');
        }
    }
    const body = table.tBodies[0];
    const rows = body ? Array.prototype.slice.call(body.rows).filter(r => r.cells.length > 1).length : 0;
    /*
     * A filter box above four rows is furniture, not help. It is also skipped where
     * the tab already has its own search, so a reader is never given two boxes that
     * filter the same rows by different rules.
     */
    const owner = table.closest('.tab-pane') || document;
    const hasOwnSearch = !!owner.querySelector('input[id$="Search"]');
    if (rows >= 6 && !hasOwnSearch && !table.classList.contains('wq-nofilter')) {
        const bar = document.createElement('div');
        bar.className = 'wq-tfilter';
        const input = document.createElement('input');
        input.type = 'text';
        input.className = 'form-control';
        input.placeholder = '{{ lang._("Filter these rows…") }}';
        const count = document.createElement('span');
        count.className = 'wq-tcount';
        bar.appendChild(input);
        bar.appendChild(count);
        if (table.parentNode) table.parentNode.insertBefore(bar, table);
        table.wqFilterBox = input;
        table.wqCount = count;
        input.addEventListener('keyup', function() { wqApplyFilter(table); });
        wqApplyFilter(table);
    }
}

function wqEnhanceAll(root) {
    const scope = root && root.querySelectorAll ? root : document;
    for (const table of Array.prototype.slice.call(scope.querySelectorAll('table'))) {
        wqEnhanceTable(table);
    }
    if (scope !== document && scope.tagName === 'TABLE') wqEnhanceTable(scope);
}

function wqWatchTables() {
    const shell = document.querySelector('.wq-shell');
    if (!shell || !window.MutationObserver) return;
    wqEnhanceAll(shell);
    /*
     * Every table here is replaced wholesale by its render function, so enhancing
     * once on load would last until the first refresh. Observing additions is what
     * makes this hold for tables that do not exist yet — including any added later.
     */
    new MutationObserver(function(records) {
        for (const record of records) {
            for (const node of Array.prototype.slice.call(record.addedNodes)) {
                if (node.nodeType === 1) wqEnhanceAll(node);
            }
        }
    }).observe(shell, {childList: true, subtree: true});
    $('.wq-shell').on('click', 'th.wq-sortable', function(event) {
        event.preventDefault();
        const cell = this;
        const row = cell.parentNode;
        const table = cell.closest('table');
        if (!table) return;
        const index = Array.prototype.indexOf.call(row.cells, cell);
        const same = table.dataset.wqSortIndex === String(index);
        const direction = same
            ? (table.dataset.wqSortDir === 'asc' ? 'desc' : 'asc')
            : wqFirstDirection(table, index);
        table.dataset.wqSortIndex = String(index);
        table.dataset.wqSortDir = direction;
        for (const other of Array.prototype.slice.call(row.cells)) {
            other.classList.remove('wq-sorted');
            const arrow = other.querySelector('.wq-arrow');
            if (arrow) arrow.remove();
        }
        cell.classList.add('wq-sorted');
        const arrow = document.createElement('span');
        arrow.className = 'wq-arrow';
        arrow.textContent = direction === 'asc' ? '▲' : '▼';
        cell.appendChild(arrow);
        wqSortTable(table, index, direction);
        wqApplyFilter(table);
    });
}
$(document).ready(function() {
    loadSettings();
    refreshReports();
    refreshConsumers();
    refreshIntelligence();
    refreshBalance();
    refreshClientsTab();

    const PILLAR_MAP = {
        'summary': 'analytics',
        'consumers': 'analytics',
        'daily': 'analytics',
        'monthly': 'analytics',
        'apps': 'analytics',
        'clients': 'access',
        'limits': 'access',
        'sessions': 'live',
        'intelligence': 'system',
        'health': 'system',
        'settings': 'system'
    };

    function setPillar(pillar, targetHash) {
        $('.wq-pillar-btn').removeClass('active');
        $('.wq-pillar-btn[data-pillar="' + pillar + '"]').addClass('active');

        $('#maintabs li').each(function() {
            const p = $(this).data('pillar') || PILLAR_MAP[($(this).find('a').attr('href') || '').replace('#', '')];
            $(this).toggleClass('wq-subtab-hidden', p !== pillar);
        });

        if (targetHash) {
            $('a[href="' + targetHash + '"]').tab('show');
        } else {
            const currentActiveInPillar = $('#maintabs li.active:not(.wq-subtab-hidden) a');
            if (!currentActiveInPillar.length) {
                const firstVisible = $('#maintabs li:not(.wq-subtab-hidden) a').first();
                if (firstVisible.length) firstVisible.tab('show');
            }
        }
    }

    $('#wqPillarNav').on('click', '.wq-pillar-btn', function() {
        const pillar = $(this).data('pillar');
        setPillar(pillar);
    });

    if (window.location.hash) {
        drillFromHash();
    }

    $('#maintabs a').on('shown.bs.tab', function(event) {
        if (activeDrill && '#' + (activeDrill.pane
                || DRILL_VIEWS[activeDrill.kind].pane) !== event.target.hash) {
            closeDrill(true);
        }
        history.replaceState(null, '', event.target.hash);
        const pane = $(event.target.hash);
        pane.find('canvas').each(function() { if (wqCharts[this.id]) wqCharts[this.id].resize(); });

        const hash = (event.target.hash || '').replace('#', '');
        const pillar = PILLAR_MAP[hash];
        if (pillar && !$('.wq-pillar-btn[data-pillar="' + pillar + '"]').hasClass('active')) {
            $('.wq-pillar-btn').removeClass('active');
            $('.wq-pillar-btn[data-pillar="' + pillar + '"]').addClass('active');
            $('#maintabs li').each(function() {
                const p = $(this).data('pillar') || PILLAR_MAP[($(this).find('a').attr('href') || '').replace('#', '')];
                $(this).toggleClass('wq-subtab-hidden', p !== pillar);
            });
        }
    });

    // Initialize pillar from current hash or default to analytics
    const initialHash = (window.location.hash || '#summary').split('/')[0].replace('#', '');
    const initialPillar = PILLAR_MAP[initialHash] || 'analytics';
    setPillar(initialPillar, '#' + initialHash);

    // Universal Date Range Controls
    $('#wqUniversalRange').on('click', 'button[data-range]', function() {
        $('#wqUniversalRange button').removeClass('active');
        $(this).addClass('active');
        $('#wqCustomDateWrap').hide();
        const range = $(this).data('range');
        if ($('#consumerPeriod').val() !== range) {
            $('#consumerPeriod').val(range).trigger('change');
        }
    });

    $('#wqBtnCustomDate').on('click', function() {
        $('#wqUniversalRange button').removeClass('active');
        $(this).addClass('active');
        $('#wqCustomDateWrap').show();
        if (!$('#wqUniversalDate').val()) {
            const d = new Date();
            const yyyy = d.getFullYear();
            const mm = String(d.getMonth() + 1).padStart(2, '0');
            const dd = String(d.getDate()).padStart(2, '0');
            $('#wqUniversalDate').val(yyyy + '-' + mm + '-' + dd);
        }
        $('#wqUniversalDate').trigger('focus');
    });

    $('#wqApplyDate').on('click', function() {
        const val = $('#wqUniversalDate').val();
        if (!val) return;
        setPillar('analytics', '#daily');
        drillTo('date', val);
    });

    // Omni-Search: Instant table filtering across all active tables
    $('#wqGlobalSearch').on('input', function() {
        const q = String($(this).val() || '').toLowerCase().trim();
        const activePane = $('.tab-content > .tab-pane.active');
        activePane.find('table tbody tr').each(function() {
            const tr = $(this);
            if (tr.hasClass('wq-tfilter-row') || tr.hasClass('wq-tnorows')) return;
            const text = tr.text().toLowerCase();
            tr.toggle(!q || text.includes(q));
        });
    });

    $(document).on('keydown', function(e) {
        if (e.key === '/' && !$(e.target).is('input, textarea, select')) {
            e.preventDefault();
            $('#wqGlobalSearch').trigger('focus').select();
        } else if (e.key === 'Escape' && $(e.target).is('#wqGlobalSearch')) {
            $('#wqGlobalSearch').val('').trigger('input').blur();
        }
    });

    // Hero Quick Curfew Action for PlayStation
    $('#heroCurfewPlayStation').on('click', function() {
        const btn = $(this);
        btn.prop('disabled', true);
        ajaxCall('/api/wanquota/device_policy/get', {}, function(data) {
            const blocks = data.service_blocks || [];
            const isBlocked = blocks.some(function(b) { return String(b.service).toLowerCase() === 'playstation'; });
            if (isBlocked) {
                ajaxCall('/api/wanquota/device_policy/unblock_service', {service: 'playstation'}, function() {
                    btn.prop('disabled', false).removeClass('active').html('<i class="fa fa-gamepad"></i> <span>PlayStation Curfew</span>');
                    refreshClientsTab();
                });
            } else {
                ajaxCall('/api/wanquota/device_policy/block_service', {service: 'playstation', duration: '2h', reason: 'One-touch gaming curfew'}, function() {
                    btn.prop('disabled', false).addClass('active').html('<i class="fa fa-pause-circle"></i> <span>PlayStation Blocked (2h)</span>');
                    refreshClientsTab();
                });
            }
        });
    });

    $('#heroDataSaver').on('click', function() {
        setPillar('access', '#limits');
    });
    $('#refreshConsumers,#consumerPeriod').on('click change', refreshConsumers);
    // Delegated: the consumer tables and drill panels are re-rendered on every
    // refresh, so per-element handlers would be lost.
    $('#consumers').on('click', 'a.wq-drill', function(event) {
        event.preventDefault();
        drillTo($(this).data('drill'), $(this).data('value'));
    });
    $('#daily').on('click', 'a.wq-drill', function(event) {
        event.preventDefault();
        const kind = $(this).data('drill'), value = $(this).data('value');
        if (kind === 'date') {
            drillTo(kind, value);
            return;
        }
        if (kind === 'device') {
            $('a[href="#sessions"]').tab('show');
            openDrillByKind('device', value);
            return;
        }
        if (kind === 'domain') {
            $('a[href="#consumers"]').tab('show');
            openDrillByKind('domain', value);
            return;
        }
        drillTo(kind, value);
    });
    showWizardStep(0);
    // Bound on the container, which survives every re-render of the cards inside it.
    $('#quotaCards').on('click', '.wq-kebab', function() {
        const slot = $(this).data('slot');
        const panel = $('#quotaEdit' + slot), opening = !panel.is(':visible');
        $(this).attr('aria-expanded', opening ? 'true' : 'false');
        panel.toggle(opening);
        if (opening) { renderQuotaPreview(slot); $('#quotaAllowance' + slot).trigger('focus'); }
    });
    $('#quotaCards').on('input', '.wq-quota-input', function() { renderQuotaPreview($(this).data('slot')); });
    $('#quotaCards').on('click', '.wq-quota-save', function() { saveQuota($(this).data('slot')); });
    $('#quotaCards').on('click', '.wq-topup-add', function() {
        const slot = $(this).data('slot'), p = providerBySlot(slot);
        const add = Math.round(Number($('#topupAdd' + slot).val()));
        if (!p || !(add >= 1)) {
            $('#topupStatus' + slot).html('<span class="wq-quota-warn">{{ lang._("Enter at least 1 GB.") }}</span>');
            return;
        }
        // Several top-ups in one cycle add up; one left over from an earlier cycle does not.
        saveTopup(slot, topupGb(p) + add);
    });
    $('#quotaCards').on('click', '.wq-topup-clear', function() {
        if (confirm('{{ lang._("Remove the extra quota from this cycle?") }}')) saveTopup($(this).data('slot'), 0);
    });
    $('#quotaCards').on('click', '.wq-quota-cancel', function() {
        const slot = $(this).data('slot');
        $('#quotaEdit' + slot).hide();
        $('.wq-kebab[data-slot="' + slot + '"]').attr('aria-expanded', 'false');
        // Discard the edit rather than leaving half-typed figures to be reopened.
        const p = providerBySlot(slot);
        if (p) {
            $('#quotaAllowance' + slot).val(Number(p.quota_gb));
            $('#quotaLeft' + slot).val((Number(p.remaining) / 1e9).toFixed(2));
        }
        $('#quotaStatus' + slot).text('');
    });
    $('#wizardNext').on('click', function() { showWizardStep(wizardStep + 1); });
    $('#wizardBack').on('click', function() { showWizardStep(wizardStep - 1); });
    $('#wizardSteps').on('click', 'li', function() { showWizardStep(Number($(this).data('step'))); });
    $('#limitSearch').on('keyup', filterLimits);
    $('#deviceLimitSearch').on('keyup', filterDeviceLimits);
    $('#saveDeviceLimits').on('click', saveDeviceLimits);
    $('#verifyLimits').on('click', verifyLimits);
    // Live sessions: filter to one device, and cap a destination's domain from here.
    $('#sessions').on('click', 'a.wq-session-device', function(event) {
        event.preventDefault();
        filterSessionsByDevice(String($(this).data('device')));
    });
    $('.wq-shell').on('click', '.wq-drill-back', function(event) {
        event.preventDefault();
        closeDrill();
    });
    $('#sessionBack').on('click', function() { closeDrill(); });
    $(document).on('keydown', function(event) {
        if (event.key === 'Escape' && activeDrill) closeDrill();
    });
    /*
     * The browser's own back button. Without this the address bar would record a
     * drill-down that the browser could not return from, which is worse than not
     * recording it: back would leave the plugin entirely.
     */
    $(window).on('popstate hashchange', function() {
        if (drillHashLock) return;
        drillFromHash();
    });
    $('#sessions').on('click', '.wq-cap-session', function() {
        capSessionDomain(String($(this).data('domain')));
    });
    $('#sessions').on('click', '#sessionCapCancel', function(event) {
        event.preventDefault();
        $('#sessionCapBox').empty();
    });
    $('#sessions').on('click', '#sessionCapApply', function() {
        const domain = String($(this).data('domain'));
        const service = String($('#sessionCapService').val() || '');
        $(this).prop('disabled', true);
        ajaxCall('/api/wanquota/limits/addHostname', {service: service, hostname: domain},
            function(result) {
                if (result.status !== 'ok') {
                    $('#sessionCapBox').html('<div class="alert alert-danger">'
                        + esc(result.error || 'The hostname could not be added') + '</div>');
                    return;
                }
                $('#sessionCapBox').html('<div class="alert alert-success">'
                    + esc(domain + ' now belongs to ' + (result.label || service)
                          + '. Its addresses join that cap as they are resolved.')
                    + '</div>');
                if (limitData) refreshLimits();
            });
    });
    $('#settings').on('change', 'input[type=checkbox]', function() {
        if (String(this.id).indexOf('_enabled') > 0) applyFieldVisibility();
    });
    $('#rescanDiscovery').on('click', function() { refreshDiscovered(true); });
    $('#limits').on('click', '#showBlockedDiscovery', function(event) {
        event.preventDefault();
        $('#blockedDiscovery').toggle();
        $(this).text($('#blockedDiscovery').is(':visible')
            ? '{{ lang._("Hide the ones that cannot be limited") }}'
            : $('#blockedDiscovery').find('tbody tr').length
              + ' {{ lang._("more that cannot be limited") }}');
    });
    $('#discoveredServices').on('click', '.wq-accept', function() {
        decideService($(this).data('domain'), 'accept');
    });
    $('#discoveredServices').on('click', '.wq-ignore', function() {
        decideService($(this).data('domain'), 'ignore');
    });
    $('a[href="#limitsService"]').on('shown.bs.tab', function() { refreshDiscovered(false); });
    startThroughput();
    $('a[href="#summary"]').on('shown.bs.tab', startThroughput);
    $('a[data-toggle="tab"]').not('a[href="#summary"]').on('shown.bs.tab', stopThroughput);
    // Summary has no drill handler of its own; Intelligence already routes through
    // drillTo, so binding it here too would run the drill twice.
    $('#summary').on('click', 'a.wq-drill[data-drill="provider"]', function(event) {
        event.preventDefault();
        openProvider($(this).data('value'), 'summary');
    });
    /*
     * Reload on tab entry as well as after a save. A change can also arrive from
     * outside this page — the MCP server can set limits and settings — so the form
     * is refreshed when it is opened rather than trusted to be current.
     */
    $('a[href="#settings"]').on('shown.bs.tab', loadSettings);
    $('a[href="#limitsService"]').on('shown.bs.tab', refreshLimits);
    $('#deviceLimitTable').on('change', '.dev-on', filterDeviceLimits);
    $('a[href="#limitsDevice"]').on('shown.bs.tab', function() {
        if (!deviceLimitData) refreshDeviceLimits();
    });
    /*
     * Always refresh on entry rather than only the first time. Usage moves, and a
     * quota page showing last hour's percentage is a page someone would act on.
     */
    $('a[href="#limitsAccess"]').on('shown.bs.tab', refreshDevicePolicy);
    $('#accessTable').on('change', '.acc-block', filterDevicePolicy);
    $('#accessSearch').on('keyup', filterDevicePolicy);
    $('#saveAccess').on('click', saveDevicePolicy);
    $('#unblockAll').on('click', function() {
        // The one destructive-sounding button that is actually the safe direction,
        // so it still asks: it discards work if the blocks were deliberate.
        if (window.confirm('{{ lang._("Release every device block? Quotas are not affected.") }}')) {
            unblockEveryDevice();
        }
    });
    $('a[href="#clients"]').on('shown.bs.tab', refreshClientsTab);
    $('#btnRefreshClientList').on('click', refreshClientsTab);
    $('#clientListSearch').on('input keyup', filterClientControlRows);
    $('#btnFilterAll').on('click', function() {
        clientControlFilter = 'all';
        filterClientControlRows();
    });
    $('#btnFilterAllowed').on('click', function() {
        clientControlFilter = 'allowed';
        filterClientControlRows();
    });
    $('#btnFilterBlocked').on('click', function() {
        clientControlFilter = 'blocked';
        filterClientControlRows();
    });
    $('#btnManualBlock').on('click', function() {
        const target = $('#manualBlockTarget').val().trim();
        if (!target) {
            alert('{{ lang._("Please specify an IP address, MAC, or hostname to block.") }}');
            return;
        }
        const duration = $('#manualBlockDuration').val();
        const reason = $('#manualBlockReason').val().trim();
        const btn = $(this);
        btn.prop('disabled', true);
        ajaxCall('/api/wanquota/device_policy/block', {device: target, duration: duration, reason: reason}, function(result) {
            btn.prop('disabled', false);
            if (result && result.status === 'ok') {
                $('#manualBlockTarget').val('');
                $('#manualBlockReason').val('');
                refreshClientsTab();
            } else {
                alert(result && result.error ? result.error : '{{ lang._("Failed to block client.") }}');
            }
        });
    });
    $('#clients').on('click', '.btn-client-prompt-block', function() {
        const device = $(this).data('device');
        const name = $(this).data('name');
        const addr = $(this).data('address');
        const mac = $(this).data('mac');

        $('#modalBlockTargetDevice').val(device);
        $('#modalBlockClientName').text(name);
        $('#modalBlockClientDetail').text(addr + (mac ? ' · ' + mac : ''));
        $('#modalBlockDuration').val('0');
        $('#modalBlockReason').val('');
        $('#modalBlockClient').modal('show');
    });
    $('#btnModalConfirmBlock').on('click', function() {
        const target = $('#modalBlockTargetDevice').val();
        if (!target) return;
        const duration = $('#modalBlockDuration').val();
        const reason = $('#modalBlockReason').val().trim();
        const btn = $(this);
        btn.prop('disabled', true);
        ajaxCall('/api/wanquota/device_policy/block', {device: target, duration: duration, reason: reason}, function(result) {
            btn.prop('disabled', false);
            $('#modalBlockClient').modal('hide');
            if (result && result.status === 'ok') {
                refreshClientsTab();
            } else {
                alert(result && result.error ? result.error : '{{ lang._("Failed to block client.") }}');
            }
        });
    });
    $('#clients').on('click', '.btn-client-unblock', function() {
        const target = $(this).data('device');
        const name = $(this).data('name') || target;
        if (!target) return;
        if (!window.confirm('{{ lang._("Unblock client ") }}' + name + '{{ lang._(" from the internet?") }}')) {
            return;
        }
        const btn = $(this);
        btn.prop('disabled', true);
        ajaxCall('/api/wanquota/device_policy/unblock', {device: target}, function(result) {
            btn.prop('disabled', false);
            if (result && result.status === 'ok') {
                refreshClientsTab();
            } else {
                alert(result && result.error ? result.error : '{{ lang._("Failed to unblock client.") }}');
            }
        });
    });
    $('#btnReleaseAllClients').on('click', function() {
        if (window.confirm('{{ lang._("Release every device block? All devices will regain internet access.") }}')) {
            const btn = $(this);
            btn.prop('disabled', true);
            ajaxCall('/api/wanquota/device_policy/unblockAll', {}, function(result) {
                btn.prop('disabled', false);
                if (result && result.status === 'ok') {
                    refreshClientsTab();
                } else {
                    alert(result && result.error ? result.error : '{{ lang._("Failed to release blocks.") }}');
                }
            });
        }
    });
    $('#serviceSearch').on('input', filterServicesGrid);
    $('#btnRefreshServicesList').on('click', refreshClientsTab);

    $('#clients').on('click', '.btn-service-prompt-block', function() {
        const service = $(this).data('service');
        const name = $(this).data('name') || service;
        $('#modalBlockTargetService').val(service);
        $('#modalBlockServiceName').text(name);
        $('#modalBlockServiceDetail').text('{{ lang._("Platform identifier:") }} ' + service);
        $('#modalBlockServiceDuration').val('0');
        $('#modalBlockServiceReason').val('');
        $('#modalBlockService').modal('show');
    });

    $('#btnModalConfirmBlockService').on('click', function() {
        const service = $('#modalBlockTargetService').val();
        if (!service) return;
        const duration = $('#modalBlockServiceDuration').val();
        const reason = $('#modalBlockServiceReason').val().trim();
        const btn = $(this);
        btn.prop('disabled', true);
        ajaxCall('/api/wanquota/device_policy/block_service', {service: service, duration: duration, reason: reason}, function(result) {
            btn.prop('disabled', false);
            $('#modalBlockService').modal('hide');
            if (result && result.status === 'ok') {
                refreshClientsTab();
            } else {
                alert(result && result.error ? result.error : '{{ lang._("Failed to block service.") }}');
            }
        });
    });

    $('#btnManualBlockService').on('click', function() {
        const service = $('#manualBlockServiceTarget').val();
        if (!service) return;
        const duration = $('#manualBlockServiceDuration').val();
        const reason = $('#manualBlockServiceReason').val().trim();
        const btn = $(this);
        btn.prop('disabled', true);
        ajaxCall('/api/wanquota/device_policy/block_service', {service: service, duration: duration, reason: reason}, function(result) {
            btn.prop('disabled', false);
            if (result && result.status === 'ok') {
                $('#manualBlockServiceReason').val('');
                refreshClientsTab();
            } else {
                alert(result && result.error ? result.error : '{{ lang._("Failed to block service.") }}');
            }
        });
    });

    $('#clients').on('click', '.btn-service-unblock', function() {
        const service = $(this).data('service');
        const name = $(this).data('name') || service;
        if (!service) return;
        if (!window.confirm('{{ lang._("Unblock platform ") }}' + name + '{{ lang._(" across the network?") }}')) {
            return;
        }
        const btn = $(this);
        btn.prop('disabled', true);
        ajaxCall('/api/wanquota/device_policy/unblock_service', {service: service}, function(result) {
            btn.prop('disabled', false);
            if (result && result.status === 'ok') {
                refreshClientsTab();
            } else {
                alert(result && result.error ? result.error : '{{ lang._("Failed to unblock service.") }}');
            }
        });
    });

    $('#btnReleaseAllServices').on('click', function() {
        if (window.confirm('{{ lang._("Release every service block? All gaming and streaming platforms will be unblocked.") }}')) {
            const btn = $(this);
            btn.prop('disabled', true);
            ajaxCall('/api/wanquota/device_policy/unblock_all_services', {}, function(result) {
                btn.prop('disabled', false);
                if (result && result.status === 'ok') {
                    refreshClientsTab();
                } else {
                    alert(result && result.error ? result.error : '{{ lang._("Failed to release service blocks.") }}');
                }
            });
        }
    });
    $('#saveBalance').on('click', saveBalance);
    $('#applyBalance').on('click', function() {
        if (window.confirm('{{ lang._("Write the computed gateway weights now, whatever dry-run says? Revert weights puts them back.") }}')) {
            actOnBalance('apply', '{{ lang._("Applying…") }}');
        }
    });
    $('#revertBalance').on('click', function() {
        actOnBalance('revert', '{{ lang._("Restoring the original weights…") }}');
    });
    $('#explainGo').on('click', function() { explainDomain($('#explainInput').val().trim()); });
    $('#explainInput').on('keydown', function(event) {
        if (event.key === 'Enter') explainDomain($(this).val().trim());
    });
    $('#saveLimits').on('click', saveLimits);
    // Toggling a card dims it immediately so the effect of the switch is visible
    // before saving.
    $('#limitCards').on('change', '.limit-on', function() {
        $(this).closest('.wq-limit').toggleClass('wq-limit-off', !$(this).is(':checked'));
    });
    // A preset and a custom rate are mutually exclusive; picking one clears the other.
    $('#limitCards').on('change', '.limit-res', function() {
        if ($(this).val()) $(this).closest('.wq-limit').find('.limit-mbit').val('');
    });
    $('#limitCards').on('input', '.limit-mbit', function() {
        if ($(this).val()) $(this).closest('.wq-limit').find('.limit-res').val('');
    });
    /*
     * Always refresh, not only on the first visit. This previously reloaded only when
     * nothing had been loaded yet, which left the shared enable and dry-run switches
     * showing whatever they showed the first time the tab was opened — so changing
     * them in Settings left Limits contradicting the configuration, and the state a
     * user read here could be stale in either direction.
     */
    $('#maintabs a[href="#limits"]').on('shown.bs.tab', function() {
        refreshLimits();
        refreshDiscovered(false);
    });
    wqWatchTables();
    $('#refreshSessions').on('click', refreshSessions);
    /*
     * Re-render from the payload already held rather than refetching: the order is a
     * view over the same data, and a refetch would reset the rate measurements that
     * "throughput" depends on.
     */
    $('#sessions').on('click', 'a.wq-session-sort', function(event) {
        event.preventDefault();
        sessionOrder = $(this).data('order');
        if (currentSessionData) renderSessions(currentSessionData);
        // Re-render an open device view too, through the drill machinery that already
        // knows which device is showing.
        if (activeDrill && activeDrill.kind === 'device') refreshDrill();
    });
    $('#sessionSearch').on('keyup', filterSessions);
    $('#apps,#sessions').on('click', 'a.wq-drill', function(event) {
        event.preventDefault();
        const kind = $(this).data('drill'), value = $(this).data('value');
        if (kind === 'app') { openDrillByKind('app', value); return; }
        if (kind === 'explain') { $('a[href="#apps"]').tab('show'); explainDomain(value); return; }
        $('a[href="#consumers"]').tab('show');
        drillTo(kind, value);
    });
    $('#maintabs a[href="#sessions"]').on('shown.bs.tab', function() {
        refreshSessions();
        scheduleSessions();
    });
    $('#sessionAuto').on('change', scheduleSessions);
    $('#intelligence').on('click', 'a.wq-drill', function(event) {
        event.preventDefault();
        const kind = $(this).data('drill'), value = $(this).data('value');
        if (kind === 'category') { openDrillByKind('category', value); return; }
        if (kind === 'explain') { $('a[href="#apps"]').tab('show'); explainDomain(value); return; }
        // device and domain live on the Consumers tab; show it, then drill there.
        $('a[href="#consumers"]').tab('show');
        drillTo(kind, value);
    });
    $('#intelligence').on('click', '#categoryClear', function() { $('#categoryDrill').empty(); });
    $('#drillClear').on('click', function() {
        $('#drillDevice').val('');
        $('#drillDomain').val('');
        refreshMatrix();
    });
    $('#drillDevice,#drillDomain').on('change', refreshMatrix);
    $('#refreshIntelligence,#intelligencePeriod').on('click change', function() {
        refreshIntelligence();
        // The balance panel lives on this tab and answers a different question, so it
        // reloads with it rather than only on page load.
        refreshBalance();
    });
    $('#maintabs a[href="#intelligence"]').on('shown.bs.tab', refreshBalance);
    $('#intelligenceSearch').on('input', filterIntelligence);
    $('#applyOverride').on('click',function(){const button=$(this),payload={provider:$('#overrideProvider').val(),mode:$('#overrideMode').val(),hours:$('#overrideHours').val()};button.prop('disabled',true);$('#overrideStatus').text('Applying…');ajaxCall('/api/wanquota/override',payload,function(result){button.prop('disabled',false);$('#overrideStatus').text(result.status==='ok'?'Override saved until '+new Date(result.expires*1000).toLocaleString():(result.error||'Override failed'));refreshIntelligence();});});
    $('#unitToggle').on('click',function(){wqUnit=wqUnit==='GB'?'MB':'GB';$(this).text(wqUnit);refreshReports();refreshConsumers();if(currentIntelligenceData)renderIntelligence(currentIntelligenceData);});
    $('#contrastToggle').on('click',function(){$('.wq-shell').toggleClass('wq-contrast');});
    $('#wallboardToggle').on('click',function(){$('body').toggleClass('wq-wallboard');if($('body').hasClass('wq-wallboard'))$('a[href="#intelligence"]').tab('show');Object.values(wqCharts).forEach(c=>c.resize());});
    $('#exportSummaryCsv').on('click', function() {
        if (!currentSummaryData) return;
        const rows = (currentSummaryData.providers || []).map(p => [p.name, p.logical_interface, p.interface, p.start, p.end, p.rx, p.tx, p.used, p.quota, p.remaining, p.percent, p.daily_budget, p.projected]);
        downloadReport('wan-quota-summary.csv', csvDocument(['provider','logical_interface','interface','cycle_start','cycle_end','download_bytes','upload_bytes','used_bytes','quota_bytes','remaining_bytes','percent','daily_budget_bytes','projected_bytes'], rows), 'text/csv;charset=utf-8');
    });
    $('#exportSummaryJson').on('click', function() { if (currentSummaryData) downloadReport('wan-quota-summary.json', JSON.stringify(currentSummaryData, null, 2), 'application/json'); });
    $('#exportConsumersCsv').on('click', function() {
        if (!currentConsumerData) return;
        const rows = (currentConsumerData.device_domains || []).map(r => [currentConsumerData.period, r.device, r.name, r.domain, r.total]);
        downloadReport('wan-consumers-' + currentConsumerData.period + '.csv', csvDocument(['period','device_ip','device_name','domain','attributed_bytes'], rows), 'text/csv;charset=utf-8');
    });
    $('#exportConsumersJson').on('click', function() { if (currentConsumerData) downloadReport('wan-consumers-' + currentConsumerData.period + '.json', JSON.stringify(currentConsumerData, null, 2), 'application/json'); });
    $('#saveAct').click(function() {
        $('#saveAct_progress').addClass('fa fa-spinner fa-pulse');
        saveFormToEndpoint('/api/wanquota/settings/set', 'frm_wanquota_settings', function() {
            $('#saveAct_progress').removeClass('fa fa-spinner fa-pulse');
            refreshReports();
            refreshLimitViews();
        });
    });
});
</script>
