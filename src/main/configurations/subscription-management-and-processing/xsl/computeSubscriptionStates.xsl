<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" version="2.0">
    <xsl:output method="xml" version="1.0" encoding="UTF-8" indent="yes" omit-xml-declaration="yes"/>
    <xsl:param name="incomingSubscriptions"/>

    <!-- Current subscriptions (main input) by app|bsn -->
    <xsl:key name="currentByKey" match="result/rowset/row"
             use="concat(field[@name='APP_ID'], '|', field[@name='BSN'])"/>

    <!-- Incoming subscriptions (param) by app|bsn -->
    <xsl:key name="incomingByKey" match="csv/record"
             use="concat(APPLICATIE, '|', INP_BSN)"/>

    <xsl:template match="/">
        <xsl:variable name="currentDoc" select="/"/>
        <xsl:variable name="currentRows" select="result/rowset/row"/>
        <xsl:variable name="incomingRows" select="$incomingSubscriptions/csv/record"/>

        <!-- APP_IDs present in the incoming CSV -->
        <xsl:variable name="incomingAppIds" select="distinct-values($incomingRows/APPLICATIE)"/>

        <root>
            <!-- Exists for app + BSN, but sleutel and/or sleutel_zender differ: carries the incoming (new) values -->
            <change>
                <xsl:for-each select="$currentRows">
                    <xsl:variable name="k" select="concat(field[@name='APP_ID'], '|', field[@name='BSN'])"/>
                    <xsl:variable name="incoming" select="key('incomingByKey', $k, $incomingSubscriptions)[1]"/>
                    <xsl:if test="$incoming
                                  and (field[@name='PERSOONS_SLEUTEL'] != $incoming/SLEUTEL
                                       or field[@name='AFNEMERS_SLEUTEL'] != $incoming/SLEUTELZENDER)">
                        <xsl:for-each select="$incoming">
                            <xsl:call-template name="incomingRecord"/>
                        </xsl:for-each>
                    </xsl:if>
                </xsl:for-each>
            </change>

            <!-- Current subscriptions whose APP_ID occurs in the incoming CSV, but whose app|BSN is not in it -->
            <toBeEnded>
                <xsl:for-each select="$currentRows[field[@name='APP_ID'] = $incomingAppIds]">
                    <xsl:variable name="k" select="concat(field[@name='APP_ID'], '|', field[@name='BSN'])"/>
                    <xsl:if test="empty(key('incomingByKey', $k, $incomingSubscriptions))">
                        <xsl:call-template name="currentRecord"/>
                    </xsl:if>
                </xsl:for-each>
            </toBeEnded>

            <!-- In incoming, not in current -->
            <toBeAdded>
                <xsl:for-each select="$incomingRows">
                    <xsl:variable name="k" select="concat(APPLICATIE, '|', INP_BSN)"/>
                    <xsl:if test="empty(key('currentByKey', $k, $currentDoc))">
                        <xsl:call-template name="incomingRecord"/>
                    </xsl:if>
                </xsl:for-each>
            </toBeAdded>
        </root>
    </xsl:template>

    <!-- Context node: a row from the current data -->
    <xsl:template name="currentRecord">
        <record>
            <app_id><xsl:value-of select="field[@name='APP_ID']"/></app_id>
            <bsn><xsl:value-of select="field[@name='BSN']"/></bsn>
            <sleutel><xsl:value-of select="field[@name='PERSOONS_SLEUTEL']"/></sleutel>
            <sleutel_zender><xsl:value-of select="field[@name='AFNEMERS_SLEUTEL']"/></sleutel_zender>
        </record>
    </xsl:template>

    <!-- Context node: a record from the incoming CSV -->
    <xsl:template name="incomingRecord">
        <record>
            <app_id><xsl:value-of select="APPLICATIE"/></app_id>
            <bsn><xsl:value-of select="INP_BSN"/></bsn>
            <sleutel><xsl:value-of select="SLEUTEL"/></sleutel>
            <sleutel_zender><xsl:value-of select="SLEUTELZENDER"/></sleutel_zender>
        </record>
    </xsl:template>
</xsl:stylesheet>