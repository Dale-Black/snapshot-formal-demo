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
                        A(:href => "$(_BASE)/", :class => "btn btn-ghost btn-sm font-medium", "Overview"),
                        A(:href => "$(_BASE)/notebooks", :class => "btn btn-ghost btn-sm font-medium", "Notebooks"),
                        A(:href => "$(_BASE)/methods", :class => "btn btn-ghost btn-sm font-medium hidden sm:inline-flex", "Methods"),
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
var b=document.getElementById('fm-theme-toggle');
if(b)b.addEventListener('click',function(){
  var cur=document.documentElement.getAttribute('data-theme')||'formal-dark';
  var nxt=(cur==='formal-dark')?'formal-light':'formal-dark';
  document.documentElement.setAttribute('data-theme',nxt);
  try{localStorage.setItem('acme-formal-theme',nxt);}catch(e){}
});
document.addEventListener('click',function(e){
  var btn=e.target&&e.target.closest?e.target.closest('.fm-copy-btn'):null;
  if(!btn)return;
  var txt=btn.getAttribute('data-copy')||'';
  if(navigator.clipboard&&navigator.clipboard.writeText){
    navigator.clipboard.writeText(txt).then(function(){
      btn.textContent='Copied';
      setTimeout(function(){btn.textContent='Copy';},1400);
    });
  }
});
})();</script>"""),
    )
end
Layout
