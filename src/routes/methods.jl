const _BASE = get(ENV, "SNAPSHOT_BASE_PATH", "")

function code_block(label, snippet)
    Div(:class => "fm-panel overflow-hidden",
        Div(:class => "px-4 py-2.5 border-b border-base-300 bg-base-200/80 fm-mono text-xs text-base-content/60", label),
        Pre(:class => "p-4 overflow-x-auto text-xs sm:text-sm fm-mono text-base-content/90 leading-relaxed",
            Code(snippet)))
end

function Methods()
    Div(:class => "space-y-8 max-w-4xl",
        Div(:class => "space-y-2 border-b border-base-300 pb-6",
            Span(:class => "fm-mono text-xs uppercase tracking-[0.15em] text-accent", "Reproducible Stack"),
            H1(:class => "fm-serif text-3xl sm:text-4xl font-semibold text-base-content", "Methods & Architecture"),
            P(:class => "text-sm sm:text-base text-base-content/70 leading-relaxed",
                "How this Formal Dark portal combines a static Therapy.jl v0.5 app with live Snapshot.jl uploaded notebooks and zero backend infrastructure.")),

        Div(:class => "grid grid-cols-1 md:grid-cols-2 gap-5",
            code_block("snapshot.toml", """type = "app"
title = "Formal Research Portal"
theme = "formal-dark" """),
            code_block("app.jl", """using Therapy
app = App(
    routes_dir = "src/routes",
    components_dir = "src/components",
    title = "Formal Research Portal",
    layout = :Layout,
    output_dir = "dist",
    tailwind = false,
    base_path = get(ENV, "SNAPSHOT_BASE_PATH", ""),
)
Therapy.run(app)""")),

        code_block("Direct Hero Embed in src/routes/index.jl", """RawHtml(\"\"\"<iframe
  src="https://dale-black.snapshot.show/snapshot-demo/demo/"
  title="Live Snapshot.jl uploaded notebook"
  style="width:100%;height:560px;border:0;display:block">
</iframe>\"\"\")"""),

        Div(:class => "fm-panel p-6 flex flex-wrap items-center justify-between gap-4",
            Div(:class => "space-y-1",
                H2(:class => "fm-serif text-xl font-semibold text-base-content", "Explore the live notebooks"),
                P(:class => "text-sm text-base-content/65", "Switch between five uploaded Snapshot.jl notebooks without leaving the portal.")),
            A(:href => "$(_BASE)/notebooks", :class => "btn btn-primary btn-sm", "Open Notebooks Tab →")))
end
Methods
