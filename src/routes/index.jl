const _BASE = get(ENV, "SNAPSHOT_BASE_PATH", "")
const _HERO_NOTEBOOK_URL = "https://dale-black.snapshot.show/snapshot-demo/demo/"

function metric_card(label, title, body)
    Div(:class => "fm-panel p-5 space-y-2",
        Div(:class => "fm-mono text-[11px] uppercase tracking-[0.14em] text-accent", label),
        H3(:class => "fm-serif text-lg font-semibold text-base-content", title),
        P(:class => "text-sm text-base-content/65 leading-relaxed", body))
end

function Index()
    Div(:class => "space-y-10 sm:space-y-12",
        # Hero: Formal Dark editorial header + DIRECT embedded Snapshot.jl uploaded notebook
        Section(:class => "fm-panel fm-hero-bg overflow-hidden",
            Div(:class => "p-6 sm:p-8 space-y-5 border-b border-base-300",
                Div(:class => "flex flex-wrap items-center justify-between gap-3",
                    Div(:class => "inline-flex items-center gap-2 px-3 py-1 rounded-full border border-base-300 bg-base-200/80 fm-mono text-[11px] uppercase tracking-[0.14em] text-accent",
                        Span(:class => "fm-live-dot"),
                        "Formal Dark · Direct Snapshot.jl Embed"),
                    Span(:class => "fm-mono text-xs text-base-content/50", "Therapy.jl v0.5 · Zero Julia Server")),
                Div(:class => "grid grid-cols-1 lg:grid-cols-12 gap-5 items-end",
                    Div(:class => "lg:col-span-7 space-y-3",
                        H1(:class => "fm-serif text-3xl sm:text-5xl font-semibold text-base-content leading-[1.06]",
                            "Reproducible research, live in the browser."),
                        P(:class => "text-sm sm:text-base text-base-content/70 leading-relaxed max-w-2xl",
                            "A Formal Dark Therapy.jl portal mounting an uploaded Snapshot.jl Pluto notebook directly inside the hero. Drag sliders to recompute Julia cells in WebAssembly with no backend server.")),
                    Div(:class => "lg:col-span-5 flex flex-wrap lg:justify-end gap-2.5",
                        A(:href => _HERO_NOTEBOOK_URL, :target => "_blank", :rel => "noopener",
                            :class => "btn btn-primary whitespace-nowrap", "Open Uploaded Notebook ↗"),
                        A(:href => "$(_BASE)/notebooks", :class => "btn btn-outline border-base-300 whitespace-nowrap", "Notebooks Tab →")))),

            # Direct Hero Embed of the live Snapshot.jl uploaded notebook
            Div(:class => "bg-base-200/70 p-4 sm:p-5 space-y-3",
                Div(:class => "flex flex-wrap items-center justify-between gap-2 px-1 text-xs fm-mono text-base-content/60",
                    Div(:class => "flex items-center gap-2 min-w-0",
                        Span(:class => "badge badge-sm badge-primary badge-outline", "LIVE HERO NOTEBOOK"),
                        Span(:class => "truncate", "dale-black.snapshot.show/snapshot-demo/demo/")),
                    A(:href => _HERO_NOTEBOOK_URL, :target => "_blank", :rel => "noopener",
                        :class => "text-primary hover:underline shrink-0", "Open Fullscreen ↗")),
                Div(:class => "rounded-box overflow-hidden border border-base-300 bg-base-100 shadow-inner",
                    RawHtml("""<iframe src="$(_HERO_NOTEBOOK_URL)" title="Live Snapshot.jl uploaded notebook" loading="eager" style="width:100%;height:560px;border:0;display:block"></iframe>""")))),

        # Formal three-column architectural summary
        Section(:class => "grid grid-cols-1 md:grid-cols-3 gap-5",
            metric_card("01 · DIRECT HERO EMBED", "Zero-Click Interactivity",
                "Point the hero directly to any Snapshot.jl uploaded notebook URL so readers interact with live Julia code on first load."),
            metric_card("02 · NOTEBOOKS TAB", "Multi-Notebook Catalog",
                "Pair a formal research portal with a dedicated Notebooks tab that switches between uploaded collections and standalone reports."),
            metric_card("03 · STATIC EDGE HOSTING", "Published via GitHub Actions",
                "Therapy.jl builds static HTML and WasmGC islands in CI; Snapshot serves the finished site globally from Cloudflare.")),

        # Live Julia WasmGC island inside the Formal Dark portal
        PrecisionEstimator())
end
Index
