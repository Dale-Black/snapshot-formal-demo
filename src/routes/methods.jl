const _BASE = get(ENV, "SNAPSHOT_BASE_PATH", "")

function Methods()
    Div(:class => "space-y-10 max-w-5xl",
        Div(:class => "space-y-2 border-b border-base-300 pb-6",
            Span(:class => "fm-mono text-xs uppercase tracking-[0.15em] text-accent", "ACME Demo · Reproducible Stack"),
            H1(:class => "fm-serif text-3xl sm:text-4xl font-semibold text-base-content", "Methods & Architecture"),
            P(:class => "text-sm sm:text-base text-base-content/70 leading-relaxed max-w-3xl",
                "How this Formal Dark Therapy.jl demo embeds interactive Snapshot.jl notebooks using either a direct native DOM fragment (no iframe) or a cross-repo iframe pointing to any uploaded snapshot.show URL.")),

        # Project configuration (items-start prevents empty vertical stretch!)
        Section(:class => "space-y-4",
            H2(:class => "fm-serif text-xl sm:text-2xl font-semibold text-base-content", "1. App Configuration"),
            Div(:class => "grid grid-cols-1 lg:grid-cols-12 gap-5 items-start",
                Div(:class => "lg:col-span-5",
                    CodeBlock("snapshot.toml", """type = "app"
title = "ACME Research Lab (Demo)"
theme = "formal-dark" """, lang=:toml)),
                Div(:class => "lg:col-span-7",
                    CodeBlock("app.jl", """using Therapy

app = App(
    routes_dir     = "src/routes",
    components_dir = "src/components",
    title          = "ACME Research Lab (Demo)",
    layout         = :Layout,
    output_dir     = "dist",
    tailwind       = false,
    base_path      = get(ENV, "SNAPSHOT_BASE_PATH", ""),
)

Therapy.staticfiles(app, "notebooks-static", "notebooks-static")
Therapy.run(app)""", lang=:julia)))),

        # Both embed patterns side by side
        Section(:class => "space-y-4",
            H2(:class => "fm-serif text-xl sm:text-2xl font-semibold text-base-content", "2. Two Ways to Embed Snapshot.jl Notebooks"),
            Div(:class => "grid grid-cols-1 lg:grid-cols-2 gap-5 items-start",
                Div(:class => "space-y-3",
                    Div(:class => "space-y-1",
                        Span(:class => "badge badge-sm badge-primary badge-outline fm-mono", "OPTION A · NO IFRAME"),
                        H3(:class => "fm-serif text-lg font-semibold text-base-content", "Direct Native Fragment Embed"),
                        P(:class => "text-xs sm:text-sm text-base-content/65 leading-relaxed",
                            "Pre-export a Pluto notebook into notebooks-static/ and mount its fragment directly into your Therapy route. Inherits Formal Dark / Formal Light automatically.")),
                    CodeBlock("Export once + mount in src/routes/index.jl", """# 1. Export fragment + WasmGC assets once:
using Snapshot
Snapshot.export_notebook(
    "notebooks/harmonic_lab.jl";
    output_dir            = "notebooks-static",
    fragment              = true,
    fragment_dependencies = :host,
    assets_base           = "__PI_ASSETS_BASE__",
    theme_picker          = false,
)

# 2. Mount directly in any Therapy.jl route (zero iframe):
path = "notebooks-static/harmonic_lab.fragment.html"
frag = replace(
    read(path, String),
    "__PI_ASSETS_BASE__" => "\$(_BASE)/notebooks-static",
)
RawHtml(frag)""", lang=:julia)),

                Div(:class => "space-y-3",
                    Div(:class => "space-y-1",
                        Span(:class => "badge badge-sm badge-secondary badge-outline fm-mono", "OPTION B · EXTERNAL URL"),
                        H3(:class => "fm-serif text-lg font-semibold text-base-content", "Cross-Repo Iframe Embed"),
                        P(:class => "text-xs sm:text-sm text-base-content/65 leading-relaxed",
                            "Point an iframe at any notebook already uploaded to snapshot.show from another repository. Zero build-time coupling when the remote notebook updates.")),
                    CodeBlock("Mount in src/routes/notebooks.jl", """<iframe
  src="https://dale-black.snapshot.show/snapshot-demo/demo/"
  title="Live Snapshot.jl uploaded notebook"
  style="width:100%;height:600px;border:0;display:block">
</iframe>""", lang=:html)))),

        Div(:class => "fm-panel p-6 flex flex-wrap items-center justify-between gap-4",
            Div(:class => "space-y-1",
                H2(:class => "fm-serif text-xl font-semibold text-base-content", "Compare both embed modes live"),
                P(:class => "text-sm text-base-content/65", "Switch between five remote snapshot.show iframes and the native DOM fragment on the Notebooks tab.")),
            A(:href => "$(_BASE)/notebooks", :class => "btn btn-primary btn-sm", "Open Notebooks Tab →")))
end
Methods
