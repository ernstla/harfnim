when defined(nimony):
  {.pragma: valueRaises, raises.}
else:
  {.pragma: valueRaises.}

import ./compat
import ./tag

type
  Script* = distinct Tag
    ## ISO 15924 script wrapping an OpenType tag.

proc scriptFromBytes*(b: array[4, uint8]): Script =
  ## Builds a script from four big endian bytes.
  Script(tagFromBytes(b))
proc tag*(s: Script): Tag =
  ## Returns the underlying OpenType tag.
  Tag(s)
proc `==`*(a, b: Script): bool =
  ## True when both scripts hold the same tag.
  uint32(a) == uint32(b)
template scriptTag(a, b, c, d: char): Script =
  # Fold script constants without launching the compiler for each tag.
  Script(Tag((uint32(a) shl 24) or (uint32(b) shl 16) or
    (uint32(c) shl 8) or uint32(d)))

const Common*: Script = scriptTag('Z', 'y', 'y', 'y')
    ## Common script (Zyyy).
const Inherited*: Script = scriptTag('Z', 'i', 'n', 'h')
    ## Inherited script (Zinh).
const Arabic*: Script = scriptTag('A', 'r', 'a', 'b')
    ## Arabic script (Arab).
const Armenian*: Script = scriptTag('A', 'r', 'm', 'n')
    ## Armenian script (Armn).
const Bengali*: Script = scriptTag('B', 'e', 'n', 'g')
    ## Bengali script (Beng).
const Cyrillic*: Script = scriptTag('C', 'y', 'r', 'l')
    ## Cyrillic script (Cyrl).
const Devanagari*: Script = scriptTag('D', 'e', 'v', 'a')
    ## Devanagari script (Deva).
const Georgian*: Script = scriptTag('G', 'e', 'o', 'r')
    ## Georgian script (Geor).
const Greek*: Script = scriptTag('G', 'r', 'e', 'k')
    ## Greek script (Grek).
const Gujarati*: Script = scriptTag('G', 'u', 'j', 'r')
    ## Gujarati script (Gujr).
const Gurmukhi*: Script = scriptTag('G', 'u', 'r', 'u')
    ## Gurmukhi script (Guru).
const Hangul*: Script = scriptTag('H', 'a', 'n', 'g')
    ## Hangul script (Hang).
const Han*: Script = scriptTag('H', 'a', 'n', 'i')
    ## Han script (Hani).
const Hebrew*: Script = scriptTag('H', 'e', 'b', 'r')
    ## Hebrew script (Hebr).
const Hiragana*: Script = scriptTag('H', 'i', 'r', 'a')
    ## Hiragana script (Hira).
const Kannada*: Script = scriptTag('K', 'n', 'd', 'a')
    ## Kannada script (Knda).
const Katakana*: Script = scriptTag('K', 'a', 'n', 'a')
    ## Katakana script (Kana).
const Lao*: Script = scriptTag('L', 'a', 'o', 'o')
    ## Lao script (Laoo).
const Latin*: Script = scriptTag('L', 'a', 't', 'n')
    ## Latin script (Latn).
const Malayalam*: Script = scriptTag('M', 'l', 'y', 'm')
    ## Malayalam script (Mlym).
const Oriya*: Script = scriptTag('O', 'r', 'y', 'a')
    ## Oriya script (Orya).
const Tamil*: Script = scriptTag('T', 'a', 'm', 'l')
    ## Tamil script (Taml).
const Telugu*: Script = scriptTag('T', 'e', 'l', 'u')
    ## Telugu script (Telu).
const Thai*: Script = scriptTag('T', 'h', 'a', 'i')
    ## Thai script (Thai).
const Tibetan*: Script = scriptTag('T', 'i', 'b', 't')
    ## Tibetan script (Tibt).
const Bopomofo*: Script = scriptTag('B', 'o', 'p', 'o')
    ## Bopomofo script (Bopo).
const Braille*: Script = scriptTag('B', 'r', 'a', 'i')
    ## Braille script (Brai).
const CanadianSyllabics*: Script = scriptTag('C', 'a', 'n', 's')
    ## Canadian Syllabics script (Cans).
const Cherokee*: Script = scriptTag('C', 'h', 'e', 'r')
    ## Cherokee script (Cher).
const Ethiopic*: Script = scriptTag('E', 't', 'h', 'i')
    ## Ethiopic script (Ethi).
const Khmer*: Script = scriptTag('K', 'h', 'm', 'r')
    ## Khmer script (Khmr).
const Mongolian*: Script = scriptTag('M', 'o', 'n', 'g')
    ## Mongolian script (Mong).
const Myanmar*: Script = scriptTag('M', 'y', 'm', 'r')
    ## Myanmar script (Mymr).
const Ogham*: Script = scriptTag('O', 'g', 'a', 'm')
    ## Ogham script (Ogam).
const Runic*: Script = scriptTag('R', 'u', 'n', 'r')
    ## Runic script (Runr).
const Sinhala*: Script = scriptTag('S', 'i', 'n', 'h')
    ## Sinhala script (Sinh).
const Syriac*: Script = scriptTag('S', 'y', 'r', 'c')
    ## Syriac script (Syrc).
const Thaana*: Script = scriptTag('T', 'h', 'a', 'a')
    ## Thaana script (Thaa).
const Yi*: Script = scriptTag('Y', 'i', 'i', 'i')
    ## Yi script (Yiii).
const Deseret*: Script = scriptTag('D', 's', 'r', 't')
    ## Deseret script (Dsrt).
const Gothic*: Script = scriptTag('G', 'o', 't', 'h')
    ## Gothic script (Goth).
const OldItalic*: Script = scriptTag('I', 't', 'a', 'l')
    ## Old Italic script (Ital).
const Buhid*: Script = scriptTag('B', 'u', 'h', 'd')
    ## Buhid script (Buhd).
const Hanunoo*: Script = scriptTag('H', 'a', 'n', 'o')
    ## Hanunoo script (Hano).
const Tagalog*: Script = scriptTag('T', 'g', 'l', 'g')
    ## Tagalog script (Tglg).
const Tagbanwa*: Script = scriptTag('T', 'a', 'g', 'b')
    ## Tagbanwa script (Tagb).
const Cypriot*: Script = scriptTag('C', 'p', 'r', 't')
    ## Cypriot script (Cprt).
const Limbu*: Script = scriptTag('L', 'i', 'm', 'b')
    ## Limbu script (Limb).
const LinearB*: Script = scriptTag('L', 'i', 'n', 'b')
    ## Linear B script (Linb).
const Osmanya*: Script = scriptTag('O', 's', 'm', 'a')
    ## Osmanya script (Osma).
const Shavian*: Script = scriptTag('S', 'h', 'a', 'w')
    ## Shavian script (Shaw).
const TaiLe*: Script = scriptTag('T', 'a', 'l', 'e')
    ## Tai Le script (Tale).
const Ugaritic*: Script = scriptTag('U', 'g', 'a', 'r')
    ## Ugaritic script (Ugar).
const Buginese*: Script = scriptTag('B', 'u', 'g', 'i')
    ## Buginese script (Bugi).
const Coptic*: Script = scriptTag('C', 'o', 'p', 't')
    ## Coptic script (Copt).
const Glagolitic*: Script = scriptTag('G', 'l', 'a', 'g')
    ## Glagolitic script (Glag).
const Kharoshthi*: Script = scriptTag('K', 'h', 'a', 'r')
    ## Kharoshthi script (Khar).
const NewTaiLue*: Script = scriptTag('T', 'a', 'l', 'u')
    ## New Tai Lue script (Talu).
const OldPersian*: Script = scriptTag('X', 'p', 'e', 'o')
    ## Old Persian script (Xpeo).
const SylotiNagri*: Script = scriptTag('S', 'y', 'l', 'o')
    ## Syloti Nagri script (Sylo).
const Tifinagh*: Script = scriptTag('T', 'f', 'n', 'g')
    ## Tifinagh script (Tfng).
const Unknown*: Script = scriptTag('Z', 'z', 'z', 'z')
    ## Unknown script (Zzzz).
const Balinese*: Script = scriptTag('B', 'a', 'l', 'i')
    ## Balinese script (Bali).
const Cuneiform*: Script = scriptTag('X', 's', 'u', 'x')
    ## Cuneiform script (Xsux).
const Nko*: Script = scriptTag('N', 'k', 'o', 'o')
    ## Nko script (Nkoo).
const PhagsPa*: Script = scriptTag('P', 'h', 'a', 'g')
    ## Phags Pa script (Phag).
const Phoenician*: Script = scriptTag('P', 'h', 'n', 'x')
    ## Phoenician script (Phnx).
const Carian*: Script = scriptTag('C', 'a', 'r', 'i')
    ## Carian script (Cari).
const Cham*: Script = scriptTag('C', 'h', 'a', 'm')
    ## Cham script (Cham).
const KayahLi*: Script = scriptTag('K', 'a', 'l', 'i')
    ## Kayah Li script (Kali).
const Lepcha*: Script = scriptTag('L', 'e', 'p', 'c')
    ## Lepcha script (Lepc).
const Lycian*: Script = scriptTag('L', 'y', 'c', 'i')
    ## Lycian script (Lyci).
const Lydian*: Script = scriptTag('L', 'y', 'd', 'i')
    ## Lydian script (Lydi).
const OlChiki*: Script = scriptTag('O', 'l', 'c', 'k')
    ## Ol Chiki script (Olck).
const Rejang*: Script = scriptTag('R', 'j', 'n', 'g')
    ## Rejang script (Rjng).
const Saurashtra*: Script = scriptTag('S', 'a', 'u', 'r')
    ## Saurashtra script (Saur).
const Sundanese*: Script = scriptTag('S', 'u', 'n', 'd')
    ## Sundanese script (Sund).
const Vai*: Script = scriptTag('V', 'a', 'i', 'i')
    ## Vai script (Vaii).
const Avestan*: Script = scriptTag('A', 'v', 's', 't')
    ## Avestan script (Avst).
const Bamum*: Script = scriptTag('B', 'a', 'm', 'u')
    ## Bamum script (Bamu).
const EgyptianHieroglyphs*: Script = scriptTag('E', 'g', 'y', 'p')
    ## Egyptian Hieroglyphs script (Egyp).
const ImperialAramaic*: Script = scriptTag('A', 'r', 'm', 'i')
    ## Imperial Aramaic script (Armi).
const InscriptionalPahlavi*: Script = scriptTag('P', 'h', 'l', 'i')
    ## Inscriptional Pahlavi script (Phli).
const InscriptionalParthian*: Script = scriptTag('P', 'r', 't', 'i')
    ## Inscriptional Parthian script (Prti).
const Javanese*: Script = scriptTag('J', 'a', 'v', 'a')
    ## Javanese script (Java).
const Kaithi*: Script = scriptTag('K', 't', 'h', 'i')
    ## Kaithi script (Kthi).
const Lisu*: Script = scriptTag('L', 'i', 's', 'u')
    ## Lisu script (Lisu).
const MeeteiMayek*: Script = scriptTag('M', 't', 'e', 'i')
    ## Meetei Mayek script (Mtei).
const OldSouthArabian*: Script = scriptTag('S', 'a', 'r', 'b')
    ## Old South Arabian script (Sarb).
const OldTurkic*: Script = scriptTag('O', 'r', 'k', 'h')
    ## Old Turkic script (Orkh).
const Samaritan*: Script = scriptTag('S', 'a', 'm', 'r')
    ## Samaritan script (Samr).
const TaiTham*: Script = scriptTag('L', 'a', 'n', 'a')
    ## Tai Tham script (Lana).
const TaiViet*: Script = scriptTag('T', 'a', 'v', 't')
    ## Tai Viet script (Tavt).
const Batak*: Script = scriptTag('B', 'a', 't', 'k')
    ## Batak script (Batk).
const Brahmi*: Script = scriptTag('B', 'r', 'a', 'h')
    ## Brahmi script (Brah).
const Mandaic*: Script = scriptTag('M', 'a', 'n', 'd')
    ## Mandaic script (Mand).
const Chakma*: Script = scriptTag('C', 'a', 'k', 'm')
    ## Chakma script (Cakm).
const MeroiticCursive*: Script = scriptTag('M', 'e', 'r', 'c')
    ## Meroitic Cursive script (Merc).
const MeroiticHieroglyphs*: Script = scriptTag('M', 'e', 'r', 'o')
    ## Meroitic Hieroglyphs script (Mero).
const Miao*: Script = scriptTag('P', 'l', 'r', 'd')
    ## Miao script (Plrd).
const Sharada*: Script = scriptTag('S', 'h', 'r', 'd')
    ## Sharada script (Shrd).
const SoraSompeng*: Script = scriptTag('S', 'o', 'r', 'a')
    ## Sora Sompeng script (Sora).
const Takri*: Script = scriptTag('T', 'a', 'k', 'r')
    ## Takri script (Takr).
const BassaVah*: Script = scriptTag('B', 'a', 's', 's')
    ## Bassa Vah script (Bass).
const CaucasianAlbanian*: Script = scriptTag('A', 'g', 'h', 'b')
    ## Caucasian Albanian script (Aghb).
const Duployan*: Script = scriptTag('D', 'u', 'p', 'l')
    ## Duployan script (Dupl).
const Elbasan*: Script = scriptTag('E', 'l', 'b', 'a')
    ## Elbasan script (Elba).
const Grantha*: Script = scriptTag('G', 'r', 'a', 'n')
    ## Grantha script (Gran).
const Khojki*: Script = scriptTag('K', 'h', 'o', 'j')
    ## Khojki script (Khoj).
const Khudawadi*: Script = scriptTag('S', 'i', 'n', 'd')
    ## Khudawadi script (Sind).
const LinearA*: Script = scriptTag('L', 'i', 'n', 'a')
    ## Linear A script (Lina).
const Mahajani*: Script = scriptTag('M', 'a', 'h', 'j')
    ## Mahajani script (Mahj).
const Manichaean*: Script = scriptTag('M', 'a', 'n', 'i')
    ## Manichaean script (Mani).
const MendeKikakui*: Script = scriptTag('M', 'e', 'n', 'd')
    ## Mende Kikakui script (Mend).
const Modi*: Script = scriptTag('M', 'o', 'd', 'i')
    ## Modi script (Modi).
const Mro*: Script = scriptTag('M', 'r', 'o', 'o')
    ## Mro script (Mroo).
const Nabataean*: Script = scriptTag('N', 'b', 'a', 't')
    ## Nabataean script (Nbat).
const OldNorthArabian*: Script = scriptTag('N', 'a', 'r', 'b')
    ## Old North Arabian script (Narb).
const OldPermic*: Script = scriptTag('P', 'e', 'r', 'm')
    ## Old Permic script (Perm).
const PahawhHmong*: Script = scriptTag('H', 'm', 'n', 'g')
    ## Pahawh Hmong script (Hmng).
const Palmyrene*: Script = scriptTag('P', 'a', 'l', 'm')
    ## Palmyrene script (Palm).
const PauCinHau*: Script = scriptTag('P', 'a', 'u', 'c')
    ## Pau Cin Hau script (Pauc).
const PsalterPahlavi*: Script = scriptTag('P', 'h', 'l', 'p')
    ## Psalter Pahlavi script (Phlp).
const Siddham*: Script = scriptTag('S', 'i', 'd', 'd')
    ## Siddham script (Sidd).
const Tirhuta*: Script = scriptTag('T', 'i', 'r', 'h')
    ## Tirhuta script (Tirh).
const WarangCiti*: Script = scriptTag('W', 'a', 'r', 'a')
    ## Warang Citi script (Wara).
const Ahom*: Script = scriptTag('A', 'h', 'o', 'm')
    ## Ahom script (Ahom).
const AnatolianHieroglyphs*: Script = scriptTag('H', 'l', 'u', 'w')
    ## Anatolian Hieroglyphs script (Hluw).
const Hatran*: Script = scriptTag('H', 'a', 't', 'r')
    ## Hatran script (Hatr).
const Multani*: Script = scriptTag('M', 'u', 'l', 't')
    ## Multani script (Mult).
const OldHungarian*: Script = scriptTag('H', 'u', 'n', 'g')
    ## Old Hungarian script (Hung).
const Signwriting*: Script = scriptTag('S', 'g', 'n', 'w')
    ## Signwriting script (Sgnw).
const Adlam*: Script = scriptTag('A', 'd', 'l', 'm')
    ## Adlam script (Adlm).
const Bhaiksuki*: Script = scriptTag('B', 'h', 'k', 's')
    ## Bhaiksuki script (Bhks).
const Marchen*: Script = scriptTag('M', 'a', 'r', 'c')
    ## Marchen script (Marc).
const Osage*: Script = scriptTag('O', 's', 'g', 'e')
    ## Osage script (Osge).
const Tangut*: Script = scriptTag('T', 'a', 'n', 'g')
    ## Tangut script (Tang).
const Newa*: Script = scriptTag('N', 'e', 'w', 'a')
    ## Newa script (Newa).
const MasaramGondi*: Script = scriptTag('G', 'o', 'n', 'm')
    ## Masaram Gondi script (Gonm).
const Nushu*: Script = scriptTag('N', 's', 'h', 'u')
    ## Nushu script (Nshu).
const Soyombo*: Script = scriptTag('S', 'o', 'y', 'o')
    ## Soyombo script (Soyo).
const ZanabazarSquare*: Script = scriptTag('Z', 'a', 'n', 'b')
    ## Zanabazar Square script (Zanb).
const Dogra*: Script = scriptTag('D', 'o', 'g', 'r')
    ## Dogra script (Dogr).
const GunjalaGondi*: Script = scriptTag('G', 'o', 'n', 'g')
    ## Gunjala Gondi script (Gong).
const HanifiRohingya*: Script = scriptTag('R', 'o', 'h', 'g')
    ## Hanifi Rohingya script (Rohg).
const Makasar*: Script = scriptTag('M', 'a', 'k', 'a')
    ## Makasar script (Maka).
const Medefaidrin*: Script = scriptTag('M', 'e', 'd', 'f')
    ## Medefaidrin script (Medf).
const OldSogdian*: Script = scriptTag('S', 'o', 'g', 'o')
    ## Old Sogdian script (Sogo).
const Sogdian*: Script = scriptTag('S', 'o', 'g', 'd')
    ## Sogdian script (Sogd).
const Elymaic*: Script = scriptTag('E', 'l', 'y', 'm')
    ## Elymaic script (Elym).
const Nandinagari*: Script = scriptTag('N', 'a', 'n', 'd')
    ## Nandinagari script (Nand).
const NyiakengPuachueHmong*: Script = scriptTag('H', 'm', 'n', 'p')
    ## Nyiakeng Puachue Hmong script (Hmnp).
const Wancho*: Script = scriptTag('W', 'c', 'h', 'o')
    ## Wancho script (Wcho).
const Chorasmian*: Script = scriptTag('C', 'h', 'r', 's')
    ## Chorasmian script (Chrs).
const DivesAkuru*: Script = scriptTag('D', 'i', 'a', 'k')
    ## Dives Akuru script (Diak).
const KhitanSmallScript*: Script = scriptTag('K', 'i', 't', 's')
    ## Khitan Small Script script (Kits).
const Yezidi*: Script = scriptTag('Y', 'e', 'z', 'i')
    ## Yezidi script (Yezi).
const CyproMinoan*: Script = scriptTag('C', 'p', 'm', 'n')
    ## Cypro Minoan script (Cpmn).
const OldUyghur*: Script = scriptTag('O', 'u', 'g', 'r')
    ## Old Uyghur script (Ougr).
const Tangsa*: Script = scriptTag('T', 'n', 's', 'a')
    ## Tangsa script (Tnsa).
const Toto*: Script = scriptTag('T', 'o', 't', 'o')
    ## Toto script (Toto).
const Vithkuqi*: Script = scriptTag('V', 'i', 't', 'h')
    ## Vithkuqi script (Vith).
const Kawi*: Script = scriptTag('K', 'a', 'w', 'i')
    ## Kawi script (Kawi).
const NagMundari*: Script = scriptTag('N', 'a', 'g', 'm')
    ## Nag Mundari script (Nagm).
const Garay*: Script = scriptTag('G', 'a', 'r', 'a')
    ## Garay script (Gara).
const GurungKhema*: Script = scriptTag('G', 'u', 'k', 'h')
    ## Gurung Khema script (Gukh).
const KiratRai*: Script = scriptTag('K', 'r', 'a', 'i')
    ## Kirat Rai script (Krai).
const OlOnal*: Script = scriptTag('O', 'n', 'a', 'o')
    ## Ol Onal script (Onao).
const Sunuwar*: Script = scriptTag('S', 'u', 'n', 'u')
    ## Sunuwar script (Sunu).
const Todhri*: Script = scriptTag('T', 'o', 'd', 'r')
    ## Todhri script (Todr).
const TuluTigalari*: Script = scriptTag('T', 'u', 't', 'g')
    ## Tulu Tigalari script (Tutg).
const BeriaErfe*: Script = scriptTag('B', 'e', 'r', 'f')
    ## Beria Erfe script (Berf).
const Sidetic*: Script = scriptTag('S', 'i', 'd', 't')
    ## Sidetic script (Sidt).
const TaiYo*: Script = scriptTag('T', 'a', 'y', 'o')
    ## Tai Yo script (Tayo).
const TolongSiki*: Script = scriptTag('T', 'o', 'l', 's')
    ## Tolong Siki script (Tols).
const Jurchen*: Script = scriptTag('J', 'u', 'r', 'c')
    ## Jurchen script (Jurc).
const ProtoCuneiform*: Script = scriptTag('P', 'c', 'u', 'n')
    ## Proto Cuneiform script (Pcun).
const Seal*: Script = scriptTag('S', 'e', 'a', 'l')
    ## Seal script (Seal).
const Math*: Script = scriptTag('Z', 'm', 't', 'h')
    ## Math script (Zmth).
const MyanmarZawgyi*: Script = scriptTag('Q', 'a', 'a', 'g')
    ## Myanmar Zawgyi script (Qaag).

proc fromIso15924Tag*(t: Tag): tuple[ok: bool, script: Script] =
  ## Maps an ISO 15924 tag to a script, normalizing aliases.
  let v = t.toU32()
  if v == 0:
    return (false, Unknown)
  let norm = (v and 0xDFDFDFDFu32) or 0x00202020u32
  if (norm and 0xE0E0E0E0u32) != 0x40606060u32:
    return (true, Unknown)
  let s = Tag(norm).toStr()
  case s
  of "Aran": (true, Arabic)
  of "Cyrs": (true, Cyrillic)
  of "Geok": (true, Georgian)
  of "Hans", "Hant": (true, Han)
  of "Jamo": (true, Hangul)
  of "Latf", "Latg": (true, Latin)
  of "Syre", "Syrj", "Syrn": (true, Syriac)
  else: (true, Script(t))

proc parseScript*(s: string): Script {.valueRaises.} =
  ## Parses an ISO 15924 code; raises ValueError when empty.
  let (ok, sc) = fromIso15924Tag(tagFromStr(s))
  if not ok:
    raiseValueError("invalid script")
  sc
