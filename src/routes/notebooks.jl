const _BASE = get(ENV, "SNAPSHOT_BASE_PATH", "")

const _REMOTE_NOTEBOOKS = [
    (
        id = "demo",
        tag = "Remote Iframe · WasmGC",
        title = "Signal & Slider Playground",
        url = "https://dale-black.snapshot.show/snapshot-demo/demo/",
        summary = "Interactive Pluto slider notebook hosted in Dale-Black/snapshot-demo and embedded via iframe."
    ),
    (
        id = "combine",
        tag = "Remote Iframe · Multi-Bind",
        title = "Combined Widget Controls",
        url = "https://dale-black.snapshot.show/snapshot-demo/combine-widget/",
        summary = "PlutoUI combine controls driving multiple dependent Julia cells from another repository."
    ),
    (
        id = "two-groups",
        tag = "Remote Iframe · Statistics",
        title = "Two-Group Comparison",
        url = "https://dale-black.snapshot.show/snapshot-demo/two-groups/",
        summary = "Interactive group-difference analysis published on snapshot.show and mounted remotely."
    ),
    (
        id = "static-report",
        tag = "Remote Iframe · Report",
        title = "Static Publication Report",
        url = "https://dale-black.snapshot.show/snapshot-demo/static-report/",
        summary = "Formatted scientific report exported alongside interactive notebooks through Snapshot.jl."
    ),
    (
        id = "mit-course",
        tag = "Remote Iframe · 24 Lessons",
        title = "MIT 18.S191 Computational Thinking",
        url = "https://dale-black.snapshot.show/snapshot-computational-thinking/",
        summary = "Full 24-lesson university course hosted on snapshot.show with collapsible chapter navigation."
    ),
]

function _load_notebooks_native_fragment(slug::AbstractString)
    path = joinpath(@__DIR__, "..", "..", "notebooks-static", slug * ".fragment.html")
    isfile(path) || return nothing
    return replace(read(path, String), "__PI_ASSETS_BASE__" => "$(_BASE)/notebooks-static")
end

function Notebooks()
    native_frag = _load_notebooks_native_fragment("harmonic_lab")
    first_remote = _REMOTE_NOTEBOOKS[1]

    remote_cards = [
        RawHtml("""<button type="button" class="fm-nb-btn fm-panel p-4 text-left transition-colors hover:border-primary/60 flex flex-col gap-1.5 $(i == 1 ? "active" : "")" data-mode="iframe" data-nb-url="$(nb.url)" data-nb-title="$(nb.title)">
  <span class="fm-mono text-[10px] uppercase tracking-[0.14em] text-secondary">$(nb.tag)</span>
  <span class="fm-serif text-base font-semibold text-base-content">$(nb.title)</span>
  <span class="text-xs text-base-content/60 leading-relaxed">$(nb.summary)</span>
</button>""")
        for (i, nb) in enumerate(_REMOTE_NOTEBOOKS)
    ]

    Div(:class => "space-y-10",
        Div(:class => "flex flex-wrap items-end justify-between gap-4 border-b border-base-300 pb-6",
            Div(:class => "space-y-2 max-w-2xl",
                Span(:class => "fm-mono text-xs uppercase tracking-[0.15em] text-accent", "ACME Research Lab · Both Embed Modes"),
                H1(:class => "fm-serif text-3xl sm:text-4xl font-semibold text-base-content", "Interactive Notebooks"),
                P(:class => "text-sm sm:text-base text-base-content/70 leading-relaxed",
                    "Compare a Snapshot.jl notebook mounted directly in this page's DOM (no iframe) with five live notebooks embedded via iframe from other snapshot.show repositories.")),
            A(:href => "https://dale-black.snapshot.show/snapshot-demo/", :target => "_blank", :rel => "noopener",
                :class => "btn btn-outline btn-sm border-base-300 fm-mono", "Open Snapshot Demos Collection ↗")),

        # Section 1: Remote iframe switcher (5 verified live snapshot.show notebooks)
        Section(:class => "space-y-4",
            Div(:class => "flex flex-wrap items-center justify-between gap-2",
                Div(:class => "flex items-center gap-2.5",
                    Span(:class => "badge badge-sm badge-secondary badge-outline fm-mono", "OPTION B · REMOTE IFRAME"),
                    H2(:class => "fm-serif text-xl sm:text-2xl font-semibold text-base-content", "Embedded from External Snapshot.show URLs")),
                Span(:class => "fm-mono text-xs text-base-content/50", "Zero build-time coupling across repos")),

            Div(:class => "grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3.5", remote_cards...),

            Div(:class => "fm-panel overflow-hidden",
                Div(:class => "flex flex-wrap items-center justify-between gap-3 px-5 py-3.5 border-b border-base-300 bg-base-200/70",
                    Div(:class => "flex items-center gap-2.5 min-w-0",
                        Span(:class => "fm-live-dot"),
                        Span(:id => "fm-nb-heading", :class => "fm-serif text-base font-semibold text-base-content truncate", first_remote.title),
                        Span(:id => "fm-nb-url-label", :class => "fm-mono text-xs text-base-content/50 hidden md:inline truncate", first_remote.url)),
                    A(:id => "fm-nb-open", :href => first_remote.url, :target => "_blank", :rel => "noopener",
                        :class => "btn btn-primary btn-xs fm-mono", "Open Fullscreen ↗")),
                RawHtml("""<iframe id="fm-nb-frame" src="$(first_remote.url)" title="$(first_remote.title)" style="width:100%;height:600px;border:0;display:block;background:var(--color-base-100)"></iframe>"""))),

        # Section 2: Direct native fragment embed (no iframe, inherits Formal Dark/Light)
        Section(:class => "space-y-4",
            Div(:class => "flex flex-wrap items-center justify-between gap-2",
                Div(:class => "flex items-center gap-2.5",
                    Span(:class => "badge badge-sm badge-primary badge-outline fm-mono", "OPTION A · NATIVE DOM EMBED"),
                    H2(:class => "fm-serif text-xl sm:text-2xl font-semibold text-base-content", "Embedded Directly in This App (No Iframe)")),
                A(:href => "$(_BASE)/methods", :class => "fm-mono text-xs text-primary hover:underline", "View fragment export code →")),
            Div(:class => "fm-panel fm-native-host px-5 sm:px-7 py-5 overflow-x-clip",
                native_frag === nothing ?
                    P(:class => "text-sm text-base-content/60", "Native notebook fragment missing.") :
                    RawHtml(native_frag))),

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
