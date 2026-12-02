<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.0">
    <xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" omit-xml-declaration="yes"/>
    <xsl:param name="incomingSubscriptions"/>

    <xsl:template match="/">
        <xsl:variable name="currentSubscriptionPairs">
            <xsl:for-each select="result/rowset/row">
                <pair>
                    <key><xsl:value-of select="concat(field[@name='APP_ID'], '|', field[@name='BSN'])"/></key>
                    <record>
                        <app_id><xsl:value-of select="field[@name='APP_ID']"/></app_id>
                        <bsn><xsl:value-of select="field[@name='BSN']"/></bsn>
                        <sleutel><xsl:value-of select="field[@name='PERSOONS_SLEUTEL']"/></sleutel>
                        <sleutel_zender><xsl:value-of select="field[@name='AFNEMERS_SLEUTEL']"/></sleutel_zender>
                    </record>
                </pair>
            </xsl:for-each>
        </xsl:variable>

        <xsl:variable name="incomingSubscriptionPairs">
            <xsl:for-each select="$incomingSubscriptions/csv/record">
                <pair>
                    <key><xsl:value-of select="concat(APPLICATIE, '|', INP_BSN)"/></key>
                    <record>
                        <app_id><xsl:value-of select="APPLICATIE"/></app_id>
                        <bsn><xsl:value-of select="INP_BSN"/></bsn>
                        <sleutel><xsl:value-of select="SLEUTEL"/></sleutel>
                        <sleutel_zender><xsl:value-of select="SLEUTELZENDER"/></sleutel_zender>
                    </record>
                </pair>
            </xsl:for-each>
        </xsl:variable>

        <root>
            <!-- Exists for app + BSN, but sleutel and/or sleutel_zender differ: carries the incoming (new) values -->
            <change>
                <xsl:for-each select="$currentSubscriptionPairs/pair[key = $incomingSubscriptionPairs/pair/key]">
                    <xsl:variable name="k" select="key"/>
                    <xsl:variable name="current" select="record"/>
                    <xsl:variable name="incoming" select="$incomingSubscriptionPairs/pair[key = $k][1]/record"/>
                    <xsl:if test="$current/sleutel != $incoming/sleutel
                               or $current/sleutel_zender != $incoming/sleutel_zender">
                        <xsl:copy-of select="$incoming"/>
                    </xsl:if>
                </xsl:for-each>
            </change>
            
            <!-- <toBeEnded>
                <xsl:copy-of select="$currentSubscriptionPairs/pair[not(key/text() = $incomingSubscriptionPairs/pair/key/text())]/record"/>
            </toBeEnded> -->

            <toBeAdded>
                <xsl:copy-of select="$incomingSubscriptionPairs/pair[not(key = $currentSubscriptionPairs/pair/key)]/record"/>
            </toBeAdded>
        </root>
    </xsl:template>
</xsl:stylesheet>