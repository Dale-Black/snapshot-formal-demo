cd(@__DIR__)
using Therapy

app = App(
    routes_dir = "src/routes",
    components_dir = "src/components",
    title = "Formal Research Portal",
    layout = :Layout,
    output_dir = "dist",
    tailwind = false, # CSS built by Tailwind v4 + DaisyUI v5 in build.sh
    base_path = get(ENV, "SNAPSHOT_BASE_PATH", ""),
)

Therapy.run(app)
