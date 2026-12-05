const _BASE = get(ENV, "SNAPSHOT_BASE_PATH", "")
const _REMOTE_NOTEBOOK_URL = "https://dale-black.snapshot.show/snapshot-demo/demo/"

function Layout(children...; title="ACME Research Lab (Demo)")
    Fragment(
        RawHtml("""<link rel="stylesheet" href="$(_BASE)/styles.css">"""),
        RawHtml("""<script>(function(){try{var t=localStorage.getItem('acme-formal-theme')||'formal-dark';document.documentElement.setAttribute('data-theme',t);}catch(e){document.documentElement.setAttribute('data-theme','formal-dark');}})();</script>"""),
        RawHtml("""<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Newsreader:ital,opsz,wght@0,6..72,500;0,6..72,600;1,6..72,500&family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">"""),
        Div(:class => "min-h-screen flex flex-col bg-base-200 text-base-content",
            Header(:class => "sticky top-0 z-30 border-b border-base-300 bg-base-100/90 backdrop-blur-md",
                Div(:class => "max-w-6xl mx-auto px-5 h-16 flex items-center justify-between gap-4",
                    A(:href => "$(_BASE)/", :class => "flex items-center gap-3 group",
                        RawHtml("""<svg width="26" height="26" viewBox="0 0 28 28" fill="none" aria-hidden="true"><rect x="2" y="2" width="24" height="24" rx="6" fill="var(--color-base-200)" stroke="var(--color-primary)" stroke-width="1.5"/><path d="M8.5 19.5L14 7.5L19.5 19.5M10.5 15.5H17.5" stroke="var(--color-base-content)" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/><circle cx="14" cy="20.5" r="1.5" fill="var(--color-accent)"/></svg>"""),
                        Div(:class => "flex flex-col leading-tight",
                            Span(:class => "fm-serif text-lg font-semibold text-base-content tracking-tight", "ACME Research Lab"),
                            Span(:class => "fm-mono text-[10px] uppercase tracking-[0.16em] text-base-content/50 hidden sm:inline", "Formal Dark Demo Portal"))),
                    Nav(:class => "flex items-center gap-1 sm:gap-1.5",
                        A(:href => "$(_BASE)/", Symbol("data-fm-nav") => "overview", :class => "fm-nav-link btn btn-ghost btn-sm font-medium", "Overview"),
                        A(:href => "$(_BASE)/notebooks", Symbol("data-fm-nav") => "notebooks", :class => "fm-nav-link btn btn-ghost btn-sm font-medium", "Notebooks"),
                        A(:href => "$(_BASE)/methods", Symbol("data-fm-nav") => "methods", :class => "fm-nav-link btn btn-ghost btn-sm font-medium hidden sm:inline-flex", "Methods"),
                        A(:href => _REMOTE_NOTEBOOK_URL, :target => "_blank", :rel => "noopener",
                            :class => "btn btn-primary btn-sm hidden md:inline-flex", "Uploaded Notebook ↗"),
                        RawHtml("""<button id="fm-theme-toggle" type="button" class="btn btn-ghost btn-sm btn-square border border-base-300" title="Switch Formal Dark / Formal Light" aria-label="Toggle color theme"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M4.93 19.07l1.41-1.41M17.66 6.34l1.41-1.41"/></svg></button>""")))),
            MainEl(:id => "page-content", :class => "flex-1 w-full max-w-6xl mx-auto px-5 py-10 sm:py-12", children...),
            Footer(:class => "border-t border-base-300 bg-base-100/60",
                Div(:class => "max-w-6xl mx-auto px-5 py-7 text-xs sm:text-sm text-base-content/55 flex flex-wrap gap-3 justify-between items-center",
                    Div(:class => "flex items-center gap-2.5",
                        Span(:class => "fm-live-dot"),
                        Span("ACME Research Lab Demo · Formal Dark · Therapy.jl v0.5 + Snapshot.jl")),
                    Div(:class => "flex items-center gap-4 fm-mono text-xs",
                        A(:href => _REMOTE_NOTEBOOK_URL, :target => "_blank", :rel => "noopener", :class => "hover:text-primary transition-colors", "Remote Notebook ↗"),
                        A(:href => "https://snapshot.show/examples", :target => "_blank", :rel => "noopener", :class => "hover:text-primary transition-colors", "Snapshot.show ↗"))))),
        RawHtml("""<script>(function(){
if(window.__fmLayoutBound)return;
window.__fmLayoutBound=true;
function normPath(p){
  p=(p||'/').replace(/\\/index\\.html\$/,'');
  while(p.length>1&&p.endsWith('/'))p=p.slice(0,-1);
  return p||'/';
}
function syncNav(){
  var cur=normPath(location.pathname);
  var links=document.querySelectorAll('.fm-nav-link');
  var matched=false;
  links.forEach(function(a){
    var href=normPath(new URL(a.getAttribute('href'),location.origin).pathname);
    if(cur===href){a.setAttribute('aria-current','page');matched=true;}
    else{a.removeAttribute('aria-current');}
  });
  if(!matched){
    links.forEach(function(a){
      var key=a.getAttribute('data-fm-nav');
      if(key==='notebooks'&&cur.indexOf('/notebooks')!==-1)a.setAttribute('aria-current','page');
      else if(key==='methods'&&cur.indexOf('/methods')!==-1)a.setAttribute('aria-current','page');
      else if(key==='overview'&&cur.indexOf('/notebooks')===-1&&cur.indexOf('/methods')===-1)a.setAttribute('aria-current','page');
    });
  }
}
syncNav();
window.addEventListener('therapy:after-swap',syncNav);
window.addEventListener('popstate',syncNav);
document.addEventListener('click',function(e){
  var t=e.target;
  if(!t||!t.closest)return;
  var themeBtn=t.closest('#fm-theme-toggle');
  if(themeBtn){
    var cur=document.documentElement.getAttribute('data-theme')||'formal-dark';
    var nxt=(cur==='formal-dark')?'formal-light':'formal-dark';
    document.documentElement.setAttribute('data-theme',nxt);
    try{localStorage.setItem('acme-formal-theme',nxt);}catch(err){}
    return;
  }
  var copyBtn=t.closest('.fm-copy-btn');
  if(copyBtn){
    var txt=copyBtn.getAttribute('data-copy')||'';
    if(navigator.clipboard&&navigator.clipboard.writeText){
      navigator.clipboard.writeText(txt).then(function(){
        copyBtn.textContent='Copied';
        setTimeout(function(){copyBtn.textContent='Copy';},1400);
      });
    }
    return;
  }
  var nbBtn=t.closest('.fm-nb-btn');
  if(nbBtn){
    var url=nbBtn.getAttribute('data-nb-url');
    var title=nbBtn.getAttribute('data-nb-title');
    document.querySelectorAll('.fm-nb-btn').forEach(function(b){b.classList.remove('active');});
    nbBtn.classList.add('active');
    var frame=document.getElementById('fm-nb-frame');
    var heading=document.getElementById('fm-nb-heading');
    var urlLabel=document.getElementById('fm-nb-url-label');
    var openLink=document.getElementById('fm-nb-open');
    if(frame&&url){frame.setAttribute('src',url);frame.setAttribute('title',title||'Live notebook');}
    if(heading&&title){heading.textContent=title;}
    if(urlLabel&&url){urlLabel.textContent=url;}
    if(openLink&&url){openLink.setAttribute('href',url);}
    return;
  }
});
})();</script>"""),
    )
end
Layout
