<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
    <xsl:param name="persoonssleutelResultaten" as="node()?"/>

    <xsl:template match="/">
        <xsl:variable name="resultaten" select="$persoonssleutelResultaten//result"/>
        <persoonssleutels>
            <xsl:for-each select="bsns/bsn">
                <xsl:variable name="positie" select="position()"/>
                <persoonssleutel bsn="{normalize-space(.)}">
                    <xsl:value-of select="replace(string($resultaten[$positie]), '^\n|\n$', '')"/>
                </persoonssleutel>
            </xsl:for-each>
        </persoonssleutels>
    </xsl:template>
</xsl:stylesheet>
