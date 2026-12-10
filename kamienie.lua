-- Arkadia: analizator kamieni.
-- Autor: felixd
-- Dane punktowe pochodzą z notatek graczy
ArkKamienie = ArkKamienie or {}
local K = ArkKamienie
K.command = K.command or "i"
K.groups = {
  {"KWAS", "green"}, {"POWIETRZE", "cyan"}, {"WODA", "deep_sky_blue"},
  {"OGIEN", "orange"}, {"ZIEMIA", "tan"}, {"ELEKTRYCZNOSC", "yellow"},
  {"ZIMNO", "light_blue"}, {"MAGIA UMYSLU", "magenta"},
  {"CZYSTA MAGIA", "violet"}, {"MAGIA SMIERCI", "red"}, {"MAGIA ZYCIA", "spring_green"}
}
-- nazwa, kategoria, bonus (false = nieznany), odmiany w ekwipunku
K.db = {
 {"awenturyn",1,1,"awenturyn awenturyny awenturynow"},
 {"serpentyn",1,1,"serpentyn serpentyny serpentynow"},
 {"malachit",1,1,"malachit malachity malachitow"},
 {"diopsyd",1,2,"diopsyd diopsydy diopsydow"},
 {"chryzopraz",1,false,"chryzopraz chryzoprazy chryzoprazow"},
 {"chryzoberyl",1,false,"chryzoberyl chryzoberyle chryzoberylow"},
 {"szmaragd",1,false,"szmaragd szmaragdy szmaragdow"},
 {"azuryt",2,1,"azuryt azuryty azurytow"},
 {"nefryt",2,1,"nefryt nefryty nefrytow"},
 {"lazuryt",2,1,"lazuryt lazuryty lazurytow"},
 {"szafir",2,2,"szafir szafiry szafirow"},
 {"perla",3,1,"perla perle perly perel"},
 {"iolit",3,1,"iolit iolity iolitow"},
 {"akwamaryn",3,2,"akwamaryn akwamaryny akwamarynow"},
 {"czarna perla",3,2,"czarna perla|czarna perle|czarne perly|czarnych perel"},
 {"rodolit",4,1,"rodolit rodolity rodolitow"},
 {"agat",4,1,"agat agaty agatow"},
 {"rubin",4,2,"rubin rubiny rubinow"},
 {"apatyt",4,2,"apatyt apatyty apatytow"},
 {"topaz",4,false,"topaz topazy topazow"},
 {"kwarc",5,0.5,"kwarc kwarce kwarcow"},
 {"monacyt",5,1,"monacyt monacyty monacytow"},
 {"obsydian",5,1,"obsydian obsydiany obsydianow"},
 {"spinel",5,1,"spinel spinele spineli spinelow"},
 {"gorski krysztal",5,1,"gorski krysztal|gorskie krysztaly|gorskich krysztalow|krysztal gorski|krysztaly gorskie|krysztalow gorskich"},
 {"tytanit",5,2,"tytanit tytanity tytanitow"},
 {"onyks",6,false,"onyks onyksy onyksow"},
 {"turmalin",6,2,"turmalin turmaliny turmalinow"},
 {"granat",6,2,"granat granaty granatow"},
 {"almandyn",7,1,"almandyn almandyny almandynow"},
 {"turkus",7,2,"turkus turkusy turkusow"},
 {"zoisyt",7,false,"zoisyt zoisyty zoisytow"},
 {"fluoryt",8,1,"fluoryt fluoryty fluorytow"},
 {"piryt",8,1,"piryt piryty pirytow"},
 {"ortoklaz",8,1,"ortoklaz ortoklazy ortoklazow"},
 {"bialy opal",8,1,"bialy opal|biale opale|bialych opali|bialych opalow"},
 {"diament",8,2,"diament diamenty diamentow"},
 {"kyanit",9,1,"kyanit kyanity kyanitow cyjanit cyjanity cyjanitow"},
 {"labrador",9,1,"labrador labradory labradorow"},
 {"ametyst",9,1,"ametyst ametysty ametystow"},
 {"aleksandryt",9,1,"aleksandryt aleksandryty aleksandrytow"},
 {"oliwin",9,false,"oliwin oliwiny oliwinow"},
 {"jaspis",10,1,"jaspis jaspisy jaspisow"},
 {"karneol",10,2,"karneol karneole karneoli karneolow"},
 {"gagat",10,2,"gagat gagaty gagatow"},
 {"hematyt",10,false,"hematyt hematyty hematytow"},
 {"czarny opal",10,false,"czarny opal|czarne opale|czarnych opali|czarnych opalow"},
 {"celestyn",11,1,"celestyn celestyny celestynow"},
 {"bursztyn",11,1,"bursztyn bursztyny bursztynow"},
 {"cyrkon",11,2,"cyrkon cyrkony cyrkonow"},
 {"cytryn",11,2,"cytryn cytryny cytrynow"},
 {"rodochrozyt",11,2,"rodochrozyt rodochrozyty rodochrozytow rodochorzyt rodochorzyty rodochorzytow"},
 {"heliodor",11,3,"heliodor heliodory heliodorow"}
}
local accents = { ["ą"]="a",["ć"]="c",["ę"]="e",["ł"]="l",["ń"]="n",["ó"]="o",["ś"]="s",["ź"]="z",["ż"]="z",["Ą"]="a",["Ć"]="c",["Ę"]="e",["Ł"]="l",["Ń"]="n",["Ó"]="o",["Ś"]="s",["Ź"]="z",["Ż"]="z" }
local function norm(s)
  for a,b in pairs(accents) do s = s:gsub(a,b) end
  return s:lower():gsub("%s+", " "):match("^%s*(.-)%s*$")
end
local numbers = {jeden=1,jedna=1,jedno=1,dwa=2,dwie=2,trzy=3,cztery=4,piec=5,szesc=6,siedem=7,osiem=8,dziewiec=9,dziesiec=10,jedenascie=11,dwanascie=12,trzynascie=13,czternascie=14,pietnascie=15,szesnascie=16,siedemnascie=17,osiemnascie=18,dziewietnascie=19,dwadziescia=20}
local vague = {wiele=true,kilka=true,kilkanascie=true,kilkadziesiat=true,sporo=true,duzo=true,mnostwo=true}
local forms = {}
for _, d in ipairs(K.db) do
  local sep = d[4]:find("|",1,true) and "[^|]+" or "%S+"
  for f in d[4]:gmatch(sep) do forms[#forms+1] = {f,d} end
end
table.sort(forms,function(a,b) return #a[1] > #b[1] end)
local function recognize(s)
  for _,f in ipairs(forms) do
    if s == f[1] or s:sub(-#f[1]-1) == " "..f[1] then return f[2] end
  end
end
function K.parse(raw)
  local s = norm(raw)
  s = s:gsub("^>?%s*masz przy sobie%s*:?[ ]*", ""):gsub("%s+i%s+", ", "):gsub("[%.!]$", "")
  local result, unknown = {}, {}
  for piece in s:gmatch("[^,;]+") do
    piece = norm(piece)
    local first = piece:match("^%S+")
    if first then
      local n = numbers[first] or tonumber(first)
      local label = vague[first] and first or nil
      if n or label then piece = norm(piece:sub(#first+1)) end
      local d = recognize(piece)
      if d then
        local r = result[d[1]] or {name=d[1],group=d[2],bonus=d[3],count=0,vague={}}
        result[d[1]] = r
        if label then r.vague[#r.vague+1]=label else r.count=r.count+(n or 1) end
      elseif piece:match("%f[%a]opal%f[%A]") or piece:match("%f[%a]opale%f[%A]") or piece:match("%f[%a]opali%f[%A]") or piece:match("%f[%a]opalow%f[%A]") then
        unknown[#unknown+1]=piece
      end
    end
  end
  return result, unknown
end
local function countText(r)
  local t = table.concat(r.vague," + ")
  if r.count > 0 then return tostring(r.count)..(t~="" and " + "..t or "") end
  return t
end
local function bonusText(b)
  if not b then return "?" end
  return "+"..tostring(b):gsub("%.",",")
end
function K.report(raw)
  local result,unknown = K.parse(raw)
  K.last = result
  local total,exact,uncertain = 0,0,false
  local out = cecho or print
  out("\n<white>========== KAMIENIE ==========".."\n")
  for i,g in ipairs(K.groups) do
    local found = false
    for _,d in ipairs(K.db) do
      local r=result[d[1]]
      if r and r.group==i then
        if not found then
          out("\n<"..g[2]..">"..g[1].."\n")
          found=true
        end
        total=total+1; exact=exact+r.count
        if #r.vague>0 then uncertain=true end
        out(string.format("  <white>%-18s <grey>%-16s <yellow>%s\n",r.name,countText(r),bonusText(r.bonus)))
      end
    end
    if found and i==8 then out("  <grey>Regeneracja sil mentalnych\n") end
    if found and i==11 then out("  <grey>Regeneracja sil witalnych; bron vs nieumarli\n") end
  end
  if total==0 then out("  <grey>Brak rozpoznanych kamieni w ekwipunku.\n") end
  out("\n<white>Rozpoznane rodzaje: "..total.."; sztuki o znanej liczbie: "..exact..(uncertain and " + stosy o nieznanej liczbie" or "").."\n")
  if #unknown>0 then out("<orange>Nieustalona odmiana opalu: "..table.concat(unknown,", ").."\n") end
  out("<grey>Bonus na sztuke wg notatek; ? = brak danych. Nie jest to aktualna odpornosc postaci.\n")
  return result,unknown
end
-- Przechwytywanie odpowiedzi po aliasie. Obsługuje również podział na linie.
function K.stop()
  if K.trigger then killTrigger(K.trigger); K.trigger=nil end
  if K.timer then killTimer(K.timer); K.timer=nil end
  K.buffer=nil
end
function K.scan()
  K.stop()
  K.trigger=tempRegexTrigger("^.*$",function()
    local text=matches[1] or line or ""
    local cleaned=text:gsub("^%s*>%s*", ""):match("^%s*(.-)%s*$")
    if not K.buffer then
      if norm(cleaned):match("^masz przy sobie") then K.buffer=cleaned
      elseif norm(cleaned):match("^nie masz przy sobie") then K.stop(); K.report(""); return end
    else
      K.buffer=K.buffer.." "..cleaned
    end
    if K.buffer and K.buffer:match("[%.!]%s*$") then
      local raw=K.buffer; K.stop(); K.report(raw)
    end
  end)
  K.timer=tempTimer(8,function()
    K.stop(); cecho("\n<orange>[Kamienie] Brak kompletnej odpowiedzi ekwipunku. Sprobuj ponownie.\n")
  end)
  send(K.command)
end
if type(tempAlias)=="function" then
  if K.alias then killAlias(K.alias) end
  K.alias=tempAlias("^/kamienie$",function() K.scan() end)
end
