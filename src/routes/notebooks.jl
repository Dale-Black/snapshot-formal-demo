const _NOTEBOOKS = [
    (
        id = "demo",
        tag = "Interactive WasmGC",
        title = "Signal & Slider Playground",
        url = "https://dale-black.snapshot.show/snapshot-demo/demo/",
        summary = "Reactive Pluto notebook with continuous sliders recomputing Julia arrays and visual output in WebAssembly."
    ),
    (
        id = "combine",
        tag = "Multi-Bind Graph",
        title = "Combined Widget Controls",
        url = "https://dale-black.snapshot.show/snapshot-demo/combine-widget/",
        summary = "Demonstrates PlutoUI combine blocks driving multiple dependent Julia cells cleanly on the client."
    ),
    (
        id = "two-groups",
        tag = "Statistical Model",
        title = "Two-Group Comparison",
        url = "https://dale-black.snapshot.show/snapshot-demo/two-groups/",
        summary = "Interactive group-difference notebook comparing distributions and summary metrics directly in the browser."
    ),
    (
        id = "static-report",
        tag = "Publication Export",
        title = "Static Publication Report",
        url = "https://dale-black.snapshot.show/snapshot-demo/static-report/",
        summary = "Formatted scientific report exported alongside live notebooks through the same Snapshot.jl pipeline."
    ),
    (
        id = "mit-course",
        tag = "24-Lesson Course",
        title = "MIT 18.S191 Computational Thinking",
        url = "https://dale-black.snapshot.show/snapshot-computational-thinking/",
        summary = "A full multi-module university course collection hosted on Snapshot with collapsible chapter navigation."
    ),
]

function Notebooks()
    first_nb = _NOTEBOOKS[1]
    cards = [
        RawHtml("""<button type="button" class="fm-nb-btn fm-panel p-4 text-left transition-colors hover:border-primary/60 flex flex-col gap-1.5 $(i == 1 ? "active" : "")" data-nb-url="$(nb.url)" data-nb-title="$(nb.title)">
  <span class="fm-mono text-[10px] uppercase tracking-[0.14em] text-accent">$(nb.tag)</span>
  <span class="fm-serif text-base font-semibold text-base-content">$(nb.title)</span>
  <span class="text-xs text-base-content/60 leading-relaxed">$(nb.summary)</span>
</button>""")
        for (i, nb) in enumerate(_NOTEBOOKS)
    ]

    Div(:class => "space-y-8",
        Div(:class => "flex flex-wrap items-end justify-between gap-4 border-b border-base-300 pb-6",
            Div(:class => "space-y-2 max-w-2xl",
                Span(:class => "fm-mono text-xs uppercase tracking-[0.15em] text-accent", "Uploaded Snapshot.jl Catalog"),
                H1(:class => "fm-serif text-3xl sm:text-4xl font-semibold text-base-content", "Interactive Notebooks"),
                P(:class => "text-sm sm:text-base text-base-content/70 leading-relaxed",
                    "Select any uploaded Snapshot.jl notebook below to load it directly in the embedded viewer, or open it fullscreen on snapshot.show.")),
            A(:href => "https://dale-black.snapshot.show/snapshot-demo/", :target => "_blank", :rel => "noopener",
                :class => "btn btn-outline btn-sm border-base-300 fm-mono", "Open Source Collection ↗")),

        Div(:class => "grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3.5", cards...),

        Section(:class => "fm-panel overflow-hidden",
            Div(:class => "flex flex-wrap items-center justify-between gap-3 px-5 py-3.5 border-b border-base-300 bg-base-200/70",
                Div(:class => "flex items-center gap-2.5 min-w-0",
                    Span(:class => "fm-live-dot"),
                    Span(:id => "fm-nb-heading", :class => "fm-serif text-base font-semibold text-base-content truncate", first_nb.title),
                    Span(:id => "fm-nb-url-label", :class => "fm-mono text-xs text-base-content/50 hidden md:inline truncate", first_nb.url)),
                A(:id => "fm-nb-open", :href => first_nb.url, :target => "_blank", :rel => "noopener",
                    :class => "btn btn-primary btn-xs fm-mono", "Open Fullscreen ↗")),
            RawHtml("""<iframe id="fm-nb-frame" src="$(first_nb.url)" title="$(first_nb.title)" style="width:100%;height:640px;border:0;display:block;background:var(--color-base-100)"></iframe>""")),

        RawHtml("""<script>(function(){
var btns=document.querySelectorAll('.fm-nb-btn');
var frame=document.getElementById('fm-nb-frame');
var heading=document.getElementById('fm-nb-heading');
var urlLabel=document.getElementById('fm-nb-url-label');
var openLink=document.getElementById('fm-nb-open');
btns.forEach(function(btn){
  btn.addEventListener('click',function(){
    var url=btn.getAttribute('data-nb-url');
    var title=btn.getAttribute('data-nb-title');
    btns.forEach(function(b){b.classList.remove('active');});
    btn.classList.add('active');
    if(frame){frame.src=url;frame.title=title;}
    if(heading){heading.textContent=title;}
    if(urlLabel){urlLabel.textContent=url;}
    if(openLink){openLink.href=url;}
  });
});
})();</script>"""))
end
Notebooks
