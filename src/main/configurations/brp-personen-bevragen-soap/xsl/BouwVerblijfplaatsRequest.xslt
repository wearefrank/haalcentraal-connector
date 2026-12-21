<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                exclude-result-prefixes="xs">
    <xsl:output method="xml" indent="yes" omit-xml-declaration="yes"/>
    <xsl:param name="originalMessage" as="node()?"/>
    <xsl:param name="varZenderApplicatie"/>
    <xsl:param name="fields" as="node()?"/>
    <xsl:param name="hcRequest" as="node()?"/>

    <xsl:variable name="maxPerRequest" select="20" as="xs:integer"/>
    <xsl:variable name="scope" select="$originalMessage//*[local-name()='scope']/*[local-name()='object']"/>
    <xsl:variable name="verblijfplaatsGevraagd" select="exists($scope/*[local-name() = ('verblijfsadres', 'inp.verblijftIn',
     'sub.verblijfBuitenland', 'inp.adresHerkomst', 'inp.emigratieLand')])"/>

    <xsl:variable name="appFields" select="if ($varZenderApplicatie = 'PGAx-SG-ZVH') then $fields/root/PGAx/fields
                                           else if ($varZenderApplicatie = ('DEC_ZKN', 'TOP', 'GWS', 'LBA')) then $fields/root/*[local-name() = $varZenderApplicatie]/fields
                                           else ()"/>

    <xsl:template match="/">
        <xsl:variable name="bsns" select="distinct-values(root/personen[not(verblijfplaats/verblijfadres)]/burgerservicenummer[normalize-space()]/normalize-space())"/>
        <requests>
            <xsl:if test="starts-with($hcRequest/root/type, 'Zoek') and $appFields = 'verblijfplaats' and $verblijfplaatsGevraagd">
                <xsl:for-each select="1 to xs:integer(ceiling(count($bsns) div $maxPerRequest))">
                    <xsl:variable name="blok" select="."/>
                    <request>
                        <root>
                            <type>RaadpleegMetBurgerservicenummer</type>
                            <fields>burgerservicenummer</fields>
                            <fields>verblijfplaats</fields>
                            <xsl:for-each select="subsequence($bsns, ($blok - 1) * $maxPerRequest + 1, $maxPerRequest)">
                                <burgerservicenummer><xsl:value-of select="."/></burgerservicenummer>
                            </xsl:for-each>
                        </root>
                    </request>
                </xsl:for-each>
            </xsl:if>
        </requests>
    </xsl:template>
</xsl:stylesheet>
