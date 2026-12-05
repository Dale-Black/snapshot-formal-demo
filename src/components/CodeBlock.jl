# CodeBlock.jl: Crisp Formal Dark/Light syntax-highlighted code blocks with copy button.

function _esc_code(s::AbstractString)
    s = replace(s, "&" => "&amp;", "<" => "&lt;", ">" => "&gt;")
    return s
end

function _highlight_line(line::AbstractString, lang::Symbol)
    escaped = _esc_code(line)
    isempty(strip(escaped)) && return escaped
    stripped = lstrip(escaped)

    if lang === :toml
        startswith(stripped, "#") && return "<span class=\"tok-com\">$(escaped)</span>"
        m = match(r"^(\s*)([A-Za-z0-9_.-]+)(\s*=\s*)(.*)$", escaped)
        if m !== nothing
            val = m.captures[4]
            val = replace(val, r"(&quot;|\"[^\"]*\")" => s"<span class=\"tok-str\">\1</span>")
            val = replace(val, r"\b(true|false)\b" => s"<span class=\"tok-kw\">\1</span>")
            return "$(m.captures[1])<span class=\"tok-key\">$(m.captures[2])</span>$(m.captures[3])$(val)"
        end
        if startswith(stripped, "[")
            return "<span class=\"tok-kw\">$(escaped)</span>"
        end
        return escaped
    elseif lang === :html
        # Highlight attributes first (before injecting any class="..." spans!), then tag names
        s = replace(escaped, r"\b([a-zA-Z0-9_-]+)(=)(\"[^\"]*\")" => s"<span class=\"tok-attr\">\1</span>\2<span class=\"tok-str\">\3</span>")
        s = replace(s, r"(&lt;/?)([A-Za-z0-9_-]+)" => s"\1<span class=\"tok-tag\">\2</span>")
        return s
    else
        # Julia syntax highlighting (comments, strings, keywords, macros, functions)
        if startswith(stripped, "#")
            return "<span class=\"tok-com\">$(escaped)</span>"
        end
        # Split trailing comment outside quotes (simple reliable heuristic for clean docs snippets)
        code_part, comment_part = escaped, ""
        cm = match(r"^(.*?)(\s+#.*)$", escaped)
        if cm !== nothing && count(==('"'), cm.captures[1]) % 2 == 0
            code_part = cm.captures[1]
            comment_part = "<span class=\"tok-com\">$(cm.captures[2])</span>"
        end
        # Protect string literals first with placeholders
        strings = String[]
        code_part = replace(code_part, r"\"(?:\\.|[^\"\\])*\"" => m -> begin
            push!(strings, "<span class=\"tok-str\">$(m)</span>")
            "__FMSTR_$(length(strings))__"
        end)
        code_part = replace(code_part, r"\b(using|import|function|end|const|let|if|else|elseif|for|in|return|struct|true|false|nothing)\b" => s"<span class=\"tok-kw\">\1</span>")
        code_part = replace(code_part, r"(@[A-Za-z_][A-Za-z0-9_]*)" => s"<span class=\"tok-kw\">\1</span>")
        code_part = replace(code_part, r"\b([A-Za-z_][A-Za-z0-9_!]*)(?=\()" => s"<span class=\"tok-fn\">\1</span>")
        code_part = replace(code_part, r"(:[A-Za-z_][A-Za-z0-9_]*)" => s"<span class=\"tok-num\">\1</span>")
        for (i, tok) in enumerate(strings)
            code_part = replace(code_part, "__FMSTR_$(i)__" => tok)
        end
        return code_part * comment_part
    end
end

function CodeBlock(label::AbstractString, snippet::AbstractString; lang::Symbol=:julia, badge::AbstractString="")
    clean = strip(String(snippet), '\n')
    lines = split(clean, '\n')
    highlighted = join([_highlight_line(l, lang) for l in lines], "\n")
    lang_label = isempty(badge) ? uppercase(string(lang)) : badge
    raw_attr = replace(clean, "&" => "&amp;", "\"" => "&quot;", "<" => "&lt;", ">" => "&gt;", "\n" => "&#10;")
    RawHtml("""<div class="fm-code-card">
  <div class="fm-code-head">
    <div class="flex items-center gap-2 min-w-0">
      <span class="fm-mono text-xs font-medium text-base-content/85 truncate">$(_esc_code(label))</span>
      <span class="fm-mono text-[10px] uppercase tracking-wider px-1.5 py-0.5 rounded bg-base-300/60 text-base-content/60 shrink-0">$(_esc_code(lang_label))</span>
    </div>
    <button type="button" class="fm-copy-btn btn btn-ghost btn-xs fm-mono text-[11px] text-base-content/60 hover:text-primary px-2" data-copy="$(raw_attr)">Copy</button>
  </div>
  <pre class="fm-code-pre"><code>$(highlighted)</code></pre>
</div>""")
end
