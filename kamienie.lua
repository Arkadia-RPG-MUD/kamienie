-- Arkadia: analizator kamieni v2
-- Autor: felixd
-- Dane punktowe pochodza z notatek graczy

ArkKamienie = ArkKamienie or {}

local K = ArkKamienie

K.command = K.command or "i"

--[[
==============================================================================
                           KATEGORIE KAMIENI
==============================================================================

 ID | Kategoria       | Kolor          | Dodatkowe wlasciwosci
----+-----------------+----------------+--------------------------------------
  1 | KWAS            | green          |
  2 | POWIETRZE       | cyan           |
  3 | WODA            | deep_sky_blue  |
  4 | OGIEN           | orange         |
  5 | ZIEMIA          | tan            |
  6 | ELEKTRYCZNOSC   | yellow         |
  7 | ZIMNO           | light_blue     |
  8 | MAGIA UMYSLU    | magenta        | Regeneracja sil mentalnych
  9 | CZYSTA MAGIA    | violet         |
 10 | MAGIA SMIERCI   | red            |
 11 | MAGIA ZYCIA     | spring_green   | Regeneracja sil witalnych
    |                 |                | Bron przeciwko nieumarlym
----+-----------------+----------------+--------------------------------------

 Struktura kategorii:

 [ID] = {"NAZWA", "KOLOR", "DODATKOWE WLASCIWOSCI"}

 ID                     - unikalny numer kategorii
 NAZWA                  - nazwa wyswietlana w raporcie
 KOLOR                  - kolor obslugiwany przez Mudlet
 DODATKOWE WLASCIWOSCI   - tekst wyswietlany pod kategoria
 nil                    - brak dodatkowych wlasciwosci

 Dodawanie kategorii:
 - Uzyj kolejnego wolnego ID.
 - Zachowaj ciaglosc numeracji.
 - Nie zmieniaj ID istniejacych kategorii.
 - Uzupelnij ponizsza tabele K.groups.
 - Przypisz odpowiednie ID kamieniom w K.db.

==============================================================================
]]

K.groups = {
  [1]  = {"KWAS",          "green",         nil},
  [2]  = {"POWIETRZE",     "cyan",          nil},
  [3]  = {"WODA",          "deep_sky_blue", nil},
  [4]  = {"OGIEN",         "orange",        nil},
  [5]  = {"ZIEMIA",        "tan",           nil},
  [6]  = {"ELEKTRYCZNOSC", "yellow",        nil},
  [7]  = {"ZIMNO",         "light_blue",    nil},
  [8]  = {"MAGIA UMYSLU",  "magenta",       "Regeneracja sil mentalnych"},
  [9]  = {"CZYSTA MAGIA",  "violet",        nil},
  [10] = {"MAGIA SMIERCI", "red",           nil},
  [11] = {"MAGIA ZYCIA",   "spring_green",  "Regeneracja sil witalnych; bron vs nieumarli"}
}

--[[
==============================================================================
                            BAZA KAMIENI
==============================================================================

 Struktura rekordu:

 {"NAZWA", ID_KATEGORII, BONUS, "ODMIANY"}

 Pole | Opis
------+-----------------------------------------------------------------------
  1   | Podstawowa nazwa kamienia
  2   | ID kategorii z K.groups
  3   | Wartosc bonusu na jedna sztuke
  4   | Rozpoznawane odmiany nazwy
------+-----------------------------------------------------------------------

 Wartosc bonusu:

  0.5   = +0.5
  1     = +1
  2     = +2
  3     = +3
  false = brak danych

 Odmiany jednowyrazowe oddzielamy spacjami:

 "rubin rubiny rubinow"

 Odmiany wielowyrazowe oddzielamy znakiem |:

 "czarna perla|czarna perle|czarne perly|czarnych perel"

==============================================================================
]]

K.db = {

  -- 01: KWAS

  {"awenturyn",  1, 1,     "awenturyn awenturyny awenturynow"},
  {"serpentyn",  1, 1,     "serpentyn serpentyny serpentynow"},
  {"malachit",   1, 1,     "malachit malachity malachitow"},
  {"diopsyd",    1, 2,     "diopsyd diopsydy diopsydow"},
  {"chryzopraz", 1, false, "chryzopraz chryzoprazy chryzoprazow"},
  {"chryzoberyl",1, false, "chryzoberyl chryzoberyle chryzoberylow"},
  {"szmaragd",   1, false, "szmaragd szmaragdy szmaragdow"},

  -- 02: POWIETRZE

  {"azuryt",     2, 1,     "azuryt azuryty azurytow"},
  {"nefryt",     2, 1,     "nefryt nefryty nefrytow"},
  {"lazuryt",    2, 1,     "lazuryt lazuryty lazurytow"},
  {"szafir",     2, 2,     "szafir szafiry szafirow"},

  -- 03: WODA

  {"perla",       3, 1,   "perla perle perly perel"},
  {"iolit",       3, 1,   "iolit iolity iolitow"},
  {"akwamaryn",   3, 2,   "akwamaryn akwamaryny akwamarynow"},
  {"czarna perla",3, 2,   "czarna perla|czarne perly|czarnych perel"},

  -- 04: OGIEN

  {"rodolit",    4, 1,     "rodolit rodolity rodolitow"},
  {"agat",       4, 1,     "agat agaty agatow"},
  {"rubin",      4, 2,     "rubin rubiny rubinow"},
  {"apatyt",     4, 2,     "apatyt apatyty apatytow"},
  {"topaz",      4, false, "topaz topazy topazow"},

  -- 05: ZIEMIA

  {"kwarc",          5, 0.5, "kwarc kwarce kwarcow"},
  {"monacyt",        5, 1,   "monacyt monacyty monacytow"},
  {"obsydian",       5, 1,   "obsydian obsydiany obsydianow"},
  {"spinel",         5, 1,   "spinel spinele spineli spinelow"},
  {"gorski krysztal",5, 1,   "gorski krysztal|gorskie krysztaly|gorskich krysztalow"},
  {"tytanit",        5, 2,   "tytanit tytanity tytanitow"},

  -- 06: ELEKTRYCZNOSC

  {"onyks",      6, false, "onyks onyksy onyksow"},
  {"turmalin",   6, 2,     "turmalin turmaliny turmalinow"},
  {"granat",     6, 2,     "granat granaty granatow"},

  -- 07: ZIMNO

  {"almandyn",   7, 1,     "almandyn almandyny almandynow"},
  {"turkus",     7, 2,     "turkus turkusy turkusow"},
  {"zoisyt",     7, false, "zoisyt zoisyty zoisytow"},

  -- 08: MAGIA UMYSLU

  {"fluoryt",    8, 1,     "fluoryt fluoryty fluorytow"},
  {"piryt",      8, 1,     "piryt piryty pirytow"},
  {"ortoklaz",   8, 1,     "ortoklaz ortoklazy ortoklazow"},
  {"bialy opal", 8, 1,     "bialy opal|biale opale|bialych opali|bialych opalow"},
  {"diament",    8, 2,     "diament diamenty diamentow"},

  -- 09: CZYSTA MAGIA

  {"kyanit",      9, 1,     "kyanit kyanity kyanitow cyjanit cyjanity cyjanitow"},
  {"labrador",    9, 1,     "labrador labradory labradorow"},
  {"ametyst",     9, 1,     "ametyst ametysty ametystow"},
  {"aleksandryt", 9, 1,     "aleksandryt aleksandryty aleksandrytow"},
  {"oliwin",      9, false, "oliwin oliwiny oliwinow"},

  -- 10: MAGIA SMIERCI

  {"jaspis",       10, 1,     "jaspis jaspisy jaspisow"},
  {"karneol",      10, 2,     "karneol karneole karneoli karneolow"},
  {"gagat",        10, 2,     "gagat gagaty gagatow"},
  {"hematyt",      10, false, "hematyt hematyty hematytow"},
  {"czarny opal",  10, false, "czarny opal|czarne opale|czarnych opali|czarnych opalow"},

  -- 11: MAGIA ZYCIA

  {"celestyn",    11, 1, "celestyn celestyny celestynow"},
  {"bursztyn",    11, 1, "bursztyn bursztyny bursztynow"},
  {"cyrkon",      11, 2, "cyrkon cyrkony cyrkonow"},
  {"cytryn",      11, 2, "cytryn cytryny cytrynow"},
  {"rodochrozyt", 11, 2, "rodochrozyt rodochrozyty rodochrozytow rodochorzyt rodochorzyty rodochorzytow"},
  {"heliodor",    11, 3, "heliodor heliodory heliodorow"}
}

-- ============================================================================
-- NORMALIZACJA TEKSTU ASCII
-- ============================================================================

local function norm(s)
  return s:lower():gsub("%s+", " "):match("^%s*(.-)%s*$")
end

-- ============================================================================
-- ROZPOZNAWANIE LICZEBNIKOW
-- ============================================================================

local numbers = {
  jeden        = 1,
  jedna        = 1,
  jedno        = 1,
  dwa          = 2,
  dwie         = 2,
  trzy         = 3,
  cztery       = 4,
  piec         = 5,
  szesc        = 6,
  siedem       = 7,
  osiem        = 8,
  dziewiec     = 9,
  dziesiec     = 10,
  jedenascie   = 11,
  dwanascie    = 12,
  trzynascie   = 13,
  czternascie  = 14,
  pietnascie   = 15,
  szesnascie   = 16,
  siedemnascie = 17,
  osiemnascie  = 18,
  dziewietnascie = 19,
  dwadziescia  = 20
}

local vague = {
  wiele        = true,
  kilka        = true,
  kilkanascie  = true,
  kilkadziesiat = true,
  sporo        = true,
  duzo         = true,
  mnostwo      = true
}

-- ============================================================================
-- INDEKS ODMIAN KAMIENI
-- ============================================================================

local forms = {}

for _, d in ipairs(K.db) do
  local sep = d[4]:find("|", 1, true) and "[^|]+" or "%S+"

  for f in d[4]:gmatch(sep) do
    forms[#forms + 1] = {f, d}
  end
end

-- Najdluzsze nazwy sprawdzamy jako pierwsze.
-- Zapobiega to rozpoznaniu np. czarnej perly jako zwyklej perly.

table.sort(forms, function(a, b)
  return #a[1] > #b[1]
end)

local function recognize(s)
  for _, f in ipairs(forms) do
    if s == f[1] or s:sub(-#f[1] - 1) == " " .. f[1] then
      return f[2]
    end
  end
end

-- ============================================================================
-- ANALIZA EKWIPUNKU
-- ============================================================================

function K.parse(raw)

  local s = norm(raw)

  s = s:gsub("^>?%s*masz przy sobie%s*:?[ ]*", "")
       :gsub("%s+i%s+", ", ")
       :gsub("[%.!]$", "")

  local result, unknown = {}, {}

  for piece in s:gmatch("[^,;]+") do

    piece = norm(piece)

    local first = piece:match("^%S+")

    if first then

      local n = numbers[first] or tonumber(first)
      local label = vague[first] and first or nil

      if n or label then
        piece = norm(piece:sub(#first + 1))
      end

      local d = recognize(piece)

      if d then

        local r = result[d[1]] or {
          name  = d[1],
          group = d[2],
          bonus = d[3],
          count = 0,
          vague = {}
        }

        result[d[1]] = r

        if label then
          r.vague[#r.vague + 1] = label
        else
          r.count = r.count + (n or 1)
        end

      elseif piece:match("%f[%a]opal%f[%A]")
          or piece:match("%f[%a]opale%f[%A]")
          or piece:match("%f[%a]opali%f[%A]")
          or piece:match("%f[%a]opalow%f[%A]") then

        unknown[#unknown + 1] = piece

      end
    end
  end

  return result, unknown
end

-- ============================================================================
-- FORMATOWANIE WYNIKOW
-- ============================================================================

local function countText(r)

  local t = table.concat(r.vague, " + ")

  if r.count > 0 then
    return tostring(r.count) .. (t ~= "" and " + " .. t or "")
  end

  return t
end

local function bonusText(b)

  if not b then
    return "?"
  end

  return "+" .. tostring(b):gsub("%.", ",")
end

-- ============================================================================
-- GENEROWANIE RAPORTU
-- ============================================================================

function K.report(raw)

  local result, unknown = K.parse(raw)

  K.last = result

  local total = 0
  local exact = 0
  local uncertain = false

  local out = cecho or print

  out("\n<white>========== KAMIENIE ==========\n")

  for id, group in ipairs(K.groups) do

    local groupName  = group[1]
    local groupColor = group[2]
    local groupInfo  = group[3]

    local found = false

    for _, d in ipairs(K.db) do

      local r = result[d[1]]

      if r and r.group == id then

        -- Naglowek kategorii wyswietlamy tylko raz.

        if not found then
          out("\n<" .. groupColor .. ">" .. groupName .. "\n")
          found = true
        end

        total = total + 1
        exact = exact + r.count

        if #r.vague > 0 then
          uncertain = true
        end

        out(string.format(
          "  <white>%-18s <grey>%-16s <yellow>%s\n",
          r.name,
          countText(r),
          bonusText(r.bonus)
        ))

      end
    end

    -- Dodatkowe wlasciwosci kategorii.
    -- Pobierane bezposrednio z K.groups.

    if found and groupInfo and groupInfo ~= "" then
      out("  <grey>" .. groupInfo .. "\n")
    end

  end

  if total == 0 then
    out("  <grey>Brak rozpoznanych kamieni w ekwipunku.\n")
  end

  out(
    "\n<white>Rozpoznane rodzaje: " .. total ..
    "; sztuki o znanej liczbie: " .. exact ..
    (uncertain and " + stosy o nieznanej liczbie" or "") ..
    "\n"
  )

  if #unknown > 0 then
    out(
      "<orange>Nieustalona odmiana opalu: " ..
      table.concat(unknown, ", ") ..
      "\n"
    )
  end

  out("<grey>Bonus na sztuke wg notatek; ? = brak danych. Nie jest to aktualna odpornosc postaci.\n")

  return result, unknown
end

-- ============================================================================
-- OBSLUGA TRIGGEROW I TIMEROW
-- ============================================================================

function K.stop()

  if K.trigger then
    killTrigger(K.trigger)
    K.trigger = nil
  end

  if K.timer then
    killTimer(K.timer)
    K.timer = nil
  end

  K.buffer = nil
end

-- ============================================================================
-- SKANOWANIE EKWIPUNKU
-- ============================================================================

function K.scan()

  K.stop()

  K.trigger = tempRegexTrigger("^.*$", function()

    local text = matches[1] or line or ""

    local cleaned = text:gsub("^%s*>%s*", "")
                        :match("^%s*(.-)%s*$")

    if not K.buffer then

      if norm(cleaned):match("^masz przy sobie") then

        K.buffer = cleaned

      elseif norm(cleaned):match("^nie masz przy sobie") then

        K.stop()
        K.report("")
        return

      end

    else

      K.buffer = K.buffer .. " " .. cleaned

    end

    if K.buffer and K.buffer:match("[%.!]%s*$") then

      local raw = K.buffer

      K.stop()
      K.report(raw)

    end

  end)

  K.timer = tempTimer(8, function()

    K.stop()

    cecho("\n<orange>[Kamienie] Brak kompletnej odpowiedzi ekwipunku. Sprobuj ponownie.\n")

  end)

  send(K.command)

end

-- ============================================================================
-- REJESTRACJA ALIASU
-- ============================================================================

if type(tempAlias) == "function" then

  if K.alias then
    killAlias(K.alias)
  end

  K.alias = tempAlias("^/kamienie$", function()
    K.scan()
  end)

end
