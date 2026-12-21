<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
    <xsl:param name="verblijfplaatsResultaat" as="node()?"/>

    <xsl:key name="persoonOpBsn" match="personen" use="normalize-space(burgerservicenummer)"/>

    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>

    <xsl:template match="/root/personen">
        <xsl:variable name="bsn" select="normalize-space(burgerservicenummer)"/>
        <xsl:variable name="verblijfplaats" select="if ($bsn != '' and exists($verblijfplaatsResultaat))
                                                    then (key('persoonOpBsn', $bsn, $verblijfplaatsResultaat)/verblijfplaats[verblijfadres])[1]
                                                    else ()"/>
        <xsl:copy>
            <xsl:choose>
                <xsl:when test="exists($verblijfplaats)">
                    <xsl:apply-templates select="@*|node()[not(self::verblijfplaats)]"/>
                    <xsl:copy-of select="$verblijfplaats"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:apply-templates select="@*|node()"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:copy>
    </xsl:template>
</xsl:stylesheet>
