# ACME Research Lab (Formal Dark Demo)

A `formal-dark` Therapy.jl v0.5 demo application published on [snapshot.show](https://snapshot.show) demonstrating **both** ways to embed interactive `Snapshot.jl` notebooks inside a Therapy.jl app:

1. **Direct Native Fragment Embed (No `<iframe>`)**: Pre-exported with `Snapshot.export_notebook(...; fragment=true, fragment_dependencies=:host)` and mounted inline via `RawHtml(...)` so the notebook natively inherits the app's `formal-dark` / `formal-light` theme.
2. **Remote `<iframe>` Embed**: Pointing directly to uploaded `Snapshot.jl` notebooks hosted in another repository (`dale-black.snapshot.show/snapshot-demo/` and `snapshot-computational-thinking/`).

## Build locally

```bash
./build.sh
```

Output is written to `dist/`.
