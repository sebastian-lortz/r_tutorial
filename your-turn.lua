-- Draws the "Your turn" boxes in the PDF, like the teal boxes in the HTML.
local header = [[
\tcbuselibrary{breakable}
\definecolor{yourturnbg}{HTML}{EAF4F1}
\definecolor{yourturnline}{HTML}{18BC9C}
\newtcolorbox{yourturnbox}{breakable, colback=yourturnbg, colframe=yourturnline,
  boxrule=0pt, leftrule=5pt, sharp corners, left=8pt, right=8pt, top=6pt, bottom=6pt,
  before skip=10pt, after skip=10pt}
]]
local added = false

function Div(el)
  if quarto.doc.is_format("pdf") and el.classes:includes("your-turn") then
    if not added then
      quarto.doc.use_latex_package("tcolorbox")
      quarto.doc.include_text("in-header", header)
      added = true
    end
    table.insert(el.content, 1, pandoc.RawBlock("latex", "\\begin{yourturnbox}"))
    table.insert(el.content, pandoc.RawBlock("latex", "\\end{yourturnbox}"))
    return el
  end
end
