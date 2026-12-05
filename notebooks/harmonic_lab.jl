### A Pluto.jl notebook ###
# v0.20.28

#> [frontmatter]
#> title = "Damped Harmonic Signal Lab"
#> description = "Interactive ACME Research Lab notebook embedded natively via Snapshot.jl without an iframe."

using Markdown
using InteractiveUtils

# This Pluto notebook uses @bind for interactivity. When running this notebook outside of Pluto, the following 'mock version' of @bind gives bound variables a default value (instead of an error).
macro bind(def, element)
    #! format: off
    return quote
        local iv = try Base.loaded_modules[Base.PkgId(Base.UUID("6e696c72-6542-2067-7265-42206c756150"), "AbstractPlutoDingetjes")].Bonds.initial_value catch; b -> missing; end
        local el = $(esc(element))
        global $(esc(def)) = Core.applicable(Base.get, el) ? Base.get(el) : iv(el)
        el
    end
    #! format: on
end

# ╔═╡ bb000001-0000-4000-8000-000000000001
import AbstractPlutoDingetjes.Bonds

# ╔═╡ bb000002-0000-4000-8000-000000000002
begin
	struct LabSlider
		lo::Int
		hi::Int
		val::Int
	end
	function Base.show(io::IO, ::MIME"text/html", s::LabSlider)
		write(io, "<input type=\"range\" value=\"$(s.val)\" min=\"$(s.lo)\" max=\"$(s.hi)\" style=\"width:100%;max-width:320px;accent-color:var(--color-primary)\">")
	end
	Bonds.initial_value(s::LabSlider) = s.val
	Bonds.possible_values(s::LabSlider) = s.lo:s.hi
end

# ╔═╡ bb000003-0000-4000-8000-000000000003
md"""
### ACME Damped Harmonic Explorer
Drag **frequency** or **damping** below. Both cells compile to WebAssembly and run directly in this page's DOM with no `<iframe>` and no Julia server.
"""

# ╔═╡ bb000004-0000-4000-8000-000000000004
@bind freq LabSlider(1, 10, 4)

# ╔═╡ bb000005-0000-4000-8000-000000000005
@bind damping LabSlider(1, 10, 3)

# ╔═╡ bb000006-0000-4000-8000-000000000006
begin
	decay = 0.08 * damping
	omega = 2.0 * pi * (0.5 * freq)
	pts = IOBuffer()
	env_hi = IOBuffer()
	env_lo = IOBuffer()
	for i in 0:120
		t = i / 20.0
		x = 32.0 + (i / 120.0) * 536.0
		e = exp(-decay * t)
		y = 95.0 - 72.0 * e * cos(omega * t)
		y_hi = 95.0 - 72.0 * e
		y_lo = 95.0 + 72.0 * e
		i > 0 && (write(pts, " "); write(env_hi, " "); write(env_lo, " "))
		write(pts, string(round(x; digits=1), ",", round(y; digits=1)))
		write(env_hi, string(round(x; digits=1), ",", round(y_hi; digits=1)))
		write(env_lo, string(round(x; digits=1), ",", round(y_lo; digits=1)))
	end
	half_life = round(log(2.0) / decay; digits=2)
	q_factor = round(omega / (2.0 * decay); digits=1)
	HTML("""
	<div style="font-family:var(--font-sans,system-ui,sans-serif)">
	  <div style="display:flex;flex-wrap:wrap;gap:14px;align-items:center;justify-content:space-between;margin-bottom:10px;font-size:12px;opacity:.82">
	    <span><strong>ω / 2π</strong> = $(round(0.5 * freq; digits=1)) Hz &nbsp;·&nbsp; <strong>ζ</strong> = $(round(decay; digits=2)) s⁻¹</span>
	    <span><strong>t½</strong> = $(half_life) s &nbsp;·&nbsp; <strong>Q</strong> = $(q_factor)</span>
	  </div>
	  <svg viewBox="0 0 600 190" style="width:100%;height:auto;display:block;border-radius:8px;background:var(--color-base-200,#11161f);border:1px solid var(--color-base-300,#273142)">
	    <line x1="32" y1="95" x2="568" y2="95" stroke="var(--color-base-300,#273142)" stroke-width="1" stroke-dasharray="4 4"/>
	    <polyline fill="none" stroke="var(--color-accent,#cda052)" stroke-width="1.2" stroke-dasharray="4 4" opacity="0.65" points="$(String(take!(env_hi)))"/>
	    <polyline fill="none" stroke="var(--color-accent,#cda052)" stroke-width="1.2" stroke-dasharray="4 4" opacity="0.65" points="$(String(take!(env_lo)))"/>
	    <polyline fill="none" stroke="var(--color-primary,#6b97e6)" stroke-width="2.4" stroke-linejoin="round" stroke-linecap="round" points="$(String(take!(pts)))"/>
	  </svg>
	</div>
	""")
end

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
AbstractPlutoDingetjes = "6e696c72-6542-2067-7265-42206c756150"

[compat]
AbstractPlutoDingetjes = "~1.4.0"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.12.7"
manifest_format = "2.0"
project_hash = "226dbf2d0529309bb65a3f38c0a4880a96939bce"

[[deps.AbstractPlutoDingetjes]]
git-tree-sha1 = "6c3913f4e9bdf6ba3c08041a446fb1332716cbc2"
uuid = "6e696c72-6542-2067-7265-42206c756150"
version = "1.4.0"
"""

# ╔═╡ Cell order:
# ╟─bb000001-0000-4000-8000-000000000001
# ╟─bb000002-0000-4000-8000-000000000002
# ╟─bb000003-0000-4000-8000-000000000003
# ╠═bb000004-0000-4000-8000-000000000004
# ╠═bb000005-0000-4000-8000-000000000005
# ╟─bb000006-0000-4000-8000-000000000006
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
