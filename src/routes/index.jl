const _BASE = get(ENV, "SNAPSHOT_BASE_PATH", "")
const _REMOTE_NOTEBOOK_URL = "https://dale-black.snapshot.show/snapshot-demo/demo/"

function _load_native_fragment(slug::AbstractString)
    path = joinpath(@__DIR__, "..", "..", "notebooks-static", slug * ".fragment.html")
    isfile(path) || return nothing
    return replace(read(path, String), "__PI_ASSETS_BASE__" => "$(_BASE)/notebooks-static")
end

function embed_pattern_card(badge, title, body, link_href, link_text; external::Bool=false)
    Div(:class => "fm-panel p-6 flex flex-col justify-between gap-4",
        Div(:class => "space-y-2",
            Div(:class => "fm-mono text-[11px] uppercase tracking-[0.14em] text-accent", badge),
            H3(:class => "fm-serif text-xl font-semibold text-base-content", title),
            P(:class => "text-sm text-base-content/70 leading-relaxed", body)),
        Div(
            external ?
                A(:href => link_href, :target => "_blank", :rel => "noopener", :class => "fm-mono text-xs text-primary hover:underline", link_text) :
                A(:href => link_href, :class => "fm-mono text-xs text-primary hover:underline", link_text)))
end

function Index()
    native_frag = _load_native_fragment("harmonic_lab")
    Div(:class => "space-y-10 sm:space-y-12",
        # Hero: Formal Dark editorial header + DIRECT live native Snapshot.jl notebook embed (zero iframe!)
        Section(:class => "fm-panel fm-hero-bg overflow-hidden",
            Div(:class => "p-6 sm:p-8 space-y-5 border-b border-base-300",
                Div(:class => "flex flex-wrap items-center justify-between gap-3",
                    Div(:class => "inline-flex items-center gap-2 px-3 py-1 rounded-full border border-base-300 bg-base-200/80 fm-mono text-[11px] uppercase tracking-[0.14em] text-accent",
                        Span(:class => "fm-live-dot"),
                        "ACME Demo · Formal Dark · Native + Remote Embeds"),
                    Span(:class => "fm-mono text-xs text-base-content/50", "Therapy.jl v0.5 · Zero Julia Server")),
                Div(:class => "grid grid-cols-1 lg:grid-cols-12 gap-5 items-end",
                    Div(:class => "lg:col-span-7 space-y-3",
                        H1(:class => "fm-serif text-3xl sm:text-5xl font-semibold text-base-content leading-[1.06]",
                            "Reproducible research, live in the browser."),
                        P(:class => "text-sm sm:text-base text-base-content/70 leading-relaxed max-w-2xl",
                            "ACME Research Lab is a Formal Dark Therapy.jl demo showing both ways to publish Snapshot.jl notebooks: mounted directly in the page DOM below (zero iframe, inheriting this dark theme) or embedded via iframe from any uploaded snapshot.show URL.")),
                    Div(:class => "lg:col-span-5 flex flex-wrap lg:justify-end gap-2.5",
                        A(:href => _REMOTE_NOTEBOOK_URL, :target => "_blank", :rel => "noopener",
                            :class => "btn btn-primary whitespace-nowrap", "Open Remote Notebook ↗"),
                        A(:href => "$(_BASE)/notebooks", :class => "btn btn-outline border-base-300 whitespace-nowrap", "Notebooks Tab →")))),

            # Direct Native Hero Embed (Zero iframe, inherits Formal Dark & Formal Light!)
            Div(:class => "bg-base-200/70 p-4 sm:p-5 space-y-3",
                Div(:class => "flex flex-wrap items-center justify-between gap-2 px-1 text-xs fm-mono text-base-content/60",
                    Div(:class => "flex items-center gap-2 min-w-0",
                        Span(:class => "badge badge-sm badge-primary badge-outline", "NATIVE DOM EMBED · NO IFRAME"),
                        Span(:class => "truncate", "notebooks/harmonic_lab.jl (Snapshot.jl fragment)")),
                    A(:href => "$(_BASE)/notebooks", :class => "text-primary hover:underline shrink-0", "Compare with remote iframe embeds →")),
                Div(:class => "fm-native-host rounded-box border border-base-300 bg-base-100 px-5 sm:px-7 py-5 overflow-x-clip",
                    native_frag === nothing ?
                        P(:class => "text-sm text-base-content/60", "Native notebook fragment missing. Run Snapshot.export_notebook to build notebooks-static/.") :
                        RawHtml(native_frag)))),

        # Clear side-by-side explanation of BOTH embedding options
        Section(:class => "grid grid-cols-1 md:grid-cols-2 gap-5",
            embed_pattern_card(
                "OPTION A · DIRECT NATIVE FRAGMENT (ZERO IFRAME)",
                "Inline DOM embed inside your Therapy.jl app",
                "Export a Pluto notebook in this repo with Snapshot.export_notebook(..., fragment=true) and inject it with RawHtml. It shares your page's Formal Dark/Light theme tokens, typography, and layout with zero iframe boundaries.",
                "$(_BASE)/methods",
                "See Option A code in Methods →"),
            embed_pattern_card(
                "OPTION B · REMOTE IFRAME (ANOTHER REPO)",
                "Point straight to any uploaded snapshot.show URL",
                "Drop a single <iframe> pointing to a notebook already hosted on snapshot.show (such as dale-black.snapshot.show/snapshot-demo/demo/) with zero build-time coupling between repositories.",
                "$(_BASE)/notebooks",
                "Try 5 live remote iframe embeds in Notebooks →")),

        # Live Julia WasmGC island inside the Formal Dark portal
        PrecisionEstimator())
end
Index
