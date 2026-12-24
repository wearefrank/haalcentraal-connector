<!-- Zoekvraag op adres waarbij huisletter EN huisnummertoevoeging zijn opgegeven, waarvan minstens één leeg
     (expliciet leeg via xsi:nil / StUF:noValue="geenWaarde"). De BRP API kent geen filter op "leeg" en geeft dan ook
     de bewoners van bv. 15 A, 15 I en 15-2 terug. Daarom houden we alleen de personen over waarvan het adres precies past:
     - met gestructureerd verblijfadres (opgehaald met RaadpleegMetBurgerservicenummer): exacte vergelijking van
       huisletter en huisnummertoevoeging (hoofdletterongevoelig, leeg past alleen bij leeg)
     - anders op het einde van adresregel1, volgens de RvIG-afleidingsregels:
         15        -> geen letter/toevoeging
         15 c      -> huisletter c
         15 III    -> toevoeging III (begint met letter)
         15-2      -> toevoeging 2 (begint met cijfer)
         15 LToe   -> huisletter L + toevoeging Toe
     - zonder adresgegevens blijft een persoon staan (geen informatie = niet filteren)
     Werkt voor gelijk en voor vanaf/totEnMet (alleen als beide grenzen hetzelfde adres aanduiden).
     Staat vóór het ophalen van de persoonssleutels, zodat er alleen sleutels worden opgehaald (en aangemaakt)
     voor personen die in het antwoord komen. -->
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:BG="http://www.egem.nl/StUF/sector/bg/0310"
                xmlns:xsd="http://www.w3.org/2001/XMLSchema"
                exclude-result-prefixes="BG xsd">
    <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
    <xsl:param name="originalMessage" as="node()?"/>

    <xsl:variable name="selectie" select="if (exists($originalMessage//BG:gelijk)) then ($originalMessage//BG:gelijk)[1]
                                          else ($originalMessage//BG:vanaf)[1] | ($originalMessage//BG:totEnMet)[1]"/>
    <xsl:variable name="sel" select="$selectie[1]"/>
    <xsl:variable name="selHuisnummer" select="normalize-space(($sel//*[local-name()='aoa.huisnummer'])[1])"/>
    <xsl:variable name="selLetterEl" select="($sel//*[local-name()='aoa.huisletter'])[1]"/>
    <xsl:variable name="selToevEl" select="($sel//*[local-name()='aoa.huisnummertoevoeging'])[1]"/>
    <!-- bij vanaf/totEnMet alleen filteren als beide grenzen hetzelfde adres aanduiden -->
    <xsl:variable name="gelijkeGrenzen" select="every $s in $selectie satisfies
            (normalize-space(($s//*[local-name()='aoa.huisnummer'])[1]) = $selHuisnummer
         and normalize-space(($s//*[local-name()='aoa.huisletter'])[1]) = normalize-space($selLetterEl)
         and normalize-space(($s//*[local-name()='aoa.huisnummertoevoeging'])[1]) = normalize-space($selToevEl))"/>
    <xsl:variable name="selLetter" select="lower-case(normalize-space($selLetterEl))"/>
    <xsl:variable name="selToev" select="lower-case(normalize-space($selToevEl))"/>
    <!-- Zijn huisletter en toevoeging allebei gevuld, dan filtert de BRP API er zelf al op -->
    <xsl:variable name="filterActief" select="$selHuisnummer != '' and exists($selLetterEl) and exists($selToevEl)
                                              and $gelijkeGrenzen and ($selLetter = '' or $selToev = '')"/>

    <xsl:variable name="selSuffix" select="
          if ($selLetter = '' and $selToev = '') then ''
          else if ($selToev = '') then concat(' ', $selLetter)
          else if ($selLetter = '') then (if (matches($selToev, '^[0-9]')) then concat('-', $selToev) else concat(' ', $selToev))
          else concat(' ', $selLetter, $selToev)"/>
    <xsl:variable name="selHuisnummerGenormaliseerd" select="if ($selHuisnummer castable as xsd:integer) then string(xsd:integer($selHuisnummer)) else lower-case($selHuisnummer)"/>
    <xsl:variable name="eindeAdresregel1" select="concat(' ', $selHuisnummerGenormaliseerd, $selSuffix)"/>

    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>

    <xsl:template match="/root/personen">
        <xsl:variable name="adres" select="verblijfplaats/verblijfadres"/>
        <xsl:variable name="huisnummer" select="normalize-space($adres/huisnummer)"/>
        <xsl:variable name="past" as="xsd:boolean" select="
              if (not($filterActief)) then true()
              else if ($huisnummer != '')
              then (if ($huisnummer castable as xsd:integer) then string(xsd:integer($huisnummer)) else lower-case($huisnummer)) = $selHuisnummerGenormaliseerd
                   and lower-case(normalize-space($adres/huisletter)) = $selLetter
                   and lower-case(normalize-space($adres/huisnummertoevoeging)) = $selToev
              else if (normalize-space(adressering/adresregel1))
              then ends-with(lower-case(normalize-space(adressering/adresregel1)), $eindeAdresregel1)
              else true()"/>
        <xsl:if test="$past">
            <xsl:copy>
                <xsl:apply-templates select="@*|node()"/>
            </xsl:copy>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
