cd(@__DIR__)
using Therapy

app = App(
    routes_dir = "src/routes",
    components_dir = "src/components",
    title = "ACME Research Lab (Demo)",
    layout = :Layout,
    output_dir = "dist",
    tailwind = false, # CSS built by Tailwind v4 + DaisyUI v5 in build.sh
    base_path = get(ENV, "SNAPSHOT_BASE_PATH", ""),
)

# Serve committed Snapshot.jl native fragment assets (.wasm / .js) under /notebooks-static/
let nb_static = joinpath(@__DIR__, "notebooks-static")
    isdir(nb_static) && Therapy.staticfiles(app, nb_static, "notebooks-static")
end

Therapy.run(app)
