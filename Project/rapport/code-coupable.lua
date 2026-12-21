-- Rend le code en ligne sécable en LaTeX : un chemin ou un nom de fichier
-- long peut passer à la ligne après « / », « _ », « . » ou « - » au lieu de
-- déborder dans la marge.
local echap = {
  ['\\'] = '\\textbackslash{}', ['{'] = '\\{', ['}'] = '\\}',
  ['$'] = '\\$', ['&'] = '\\&', ['%'] = '\\%', ['#'] = '\\#',
  ['_'] = '\\_', ['^'] = '\\^{}', ['~'] = '\\textasciitilde{}',
}
local coupure = { ['/'] = true, ['_'] = true, ['.'] = true, ['-'] = true }

function Code(el)
  if not FORMAT:match('latex') then return nil end
  local morceaux = {}
  for _, cp in utf8.codes(el.text) do
    local c = utf8.char(cp)
    table.insert(morceaux, echap[c] or c)
    if coupure[c] then table.insert(morceaux, '\\allowbreak{}') end
  end
  return pandoc.RawInline('latex', '\\texttt{' .. table.concat(morceaux) .. '}')
end
