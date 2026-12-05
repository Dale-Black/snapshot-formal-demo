# Interactive WasmGC precision estimator compiled straight from Julia via WasmTarget.jl v0.8.
@island hydrate = :eager function PrecisionEstimator()
    samples, set_samples = create_signal(Int64(64))
    sigma_tenths, set_sigma_tenths = create_signal(Int64(12))
    ci_milli, set_ci_milli = create_signal(Int64(294))

    return Div(
        Symbol("data-precision-estimator") => "",
        :class => "fm-panel p-6 sm:p-7 space-y-5",
        Div(:class => "flex flex-wrap items-center justify-between gap-3 border-b border-base-300 pb-4",
            Div(
                Span(:class => "fm-mono text-[11px] uppercase tracking-[0.14em] text-accent font-medium", "Compiled Julia WasmGC Island"),
                H3(:class => "fm-serif text-xl sm:text-2xl font-semibold text-base-content mt-0.5", "Confidence Interval Precision Calculator")),
            Span(:class => "badge badge-outline border-base-300 fm-mono text-xs text-base-content/70", "WasmTarget.jl v0.8")),
        Div(:class => "grid grid-cols-1 md:grid-cols-3 gap-5 items-center",
            Div(:class => "rounded-box bg-base-200 border border-base-300 p-4 space-y-3",
                Div(:class => "flex items-center justify-between text-xs uppercase tracking-wider text-base-content/55 fm-mono",
                    Span("Sample size (n)"),
                    Span(:class => "text-base-content font-semibold", Span(Symbol("data-samples") => "", samples))),
                Div(:class => "flex items-center gap-2",
                    Button(:type => "button", :class => "btn btn-sm btn-outline border-base-300 flex-1 fm-mono",
                        :on_click => () -> begin
                            n = max(Int64(16), samples() - Int64(16))
                            s = sigma_tenths()
                            x = n * Int64(10000)
                            r = Int64(100)
                            for _ in 1:8
                                r = div(r + div(x, r), Int64(2))
                            end
                            set_samples(n)
                            set_ci_milli(div(Int64(19600) * s, max(Int64(1), r)))
                        end, "-16"),
                    Button(:type => "button", :class => "btn btn-sm btn-primary flex-1 fm-mono",
                        :on_click => () -> begin
                            n = min(Int64(512), samples() + Int64(16))
                            s = sigma_tenths()
                            x = n * Int64(10000)
                            r = Int64(100)
                            for _ in 1:8
                                r = div(r + div(x, r), Int64(2))
                            end
                            set_samples(n)
                            set_ci_milli(div(Int64(19600) * s, max(Int64(1), r)))
                        end, "+16"))),
            Div(:class => "rounded-box bg-base-200 border border-base-300 p-4 space-y-3",
                Div(:class => "flex items-center justify-between text-xs uppercase tracking-wider text-base-content/55 fm-mono",
                    Span("Std dev (× 0.1)"),
                    Span(:class => "text-base-content font-semibold", Span(Symbol("data-sigma") => "", sigma_tenths))),
                Div(:class => "flex items-center gap-2",
                    Button(:type => "button", :class => "btn btn-sm btn-outline border-base-300 flex-1 fm-mono",
                        :on_click => () -> begin
                            n = samples()
                            s = max(Int64(2), sigma_tenths() - Int64(2))
                            x = n * Int64(10000)
                            r = Int64(100)
                            for _ in 1:8
                                r = div(r + div(x, r), Int64(2))
                            end
                            set_sigma_tenths(s)
                            set_ci_milli(div(Int64(19600) * s, max(Int64(1), r)))
                        end, "-0.2"),
                    Button(:type => "button", :class => "btn btn-sm btn-secondary flex-1 fm-mono",
                        :on_click => () -> begin
                            n = samples()
                            s = min(Int64(40), sigma_tenths() + Int64(2))
                            x = n * Int64(10000)
                            r = Int64(100)
                            for _ in 1:8
                                r = div(r + div(x, r), Int64(2))
                            end
                            set_sigma_tenths(s)
                            set_ci_milli(div(Int64(19600) * s, max(Int64(1), r)))
                        end, "+0.2"))),
            Div(:class => "rounded-box bg-base-200 border border-primary/40 p-4 space-y-1.5",
                Div(:class => "fm-mono text-[11px] uppercase tracking-wider text-primary", "95% CI Half-Width (milli-units)"),
                Div(:class => "fm-serif text-3xl font-semibold text-base-content tabular-nums",
                    "±", Span(Symbol("data-ci-milli") => "", ci_milli), " × 10⁻³"),
                P(:class => "text-xs text-base-content/55", "Computed locally in WebAssembly on every click."))))
end
