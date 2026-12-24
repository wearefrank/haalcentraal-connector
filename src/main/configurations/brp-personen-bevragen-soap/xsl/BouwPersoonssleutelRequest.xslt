<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>

    <xsl:template match="/">
        <bsns>
            <xsl:for-each select="distinct-values(root/personen/burgerservicenummer[normalize-space()]/normalize-space())">
                <bsn><xsl:value-of select="."/></bsn>
            </xsl:for-each>
        </bsns>
    </xsl:template>
</xsl:stylesheet>
