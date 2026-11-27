<?xml version="1.0" encoding="UTF-8"?>
<!-- Copyright (C) 2026 AHMADALIPARR
     SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001 -->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:a="urn:as3:ir:assets"
  xmlns:out="urn:as3:out:assets"
  exclude-result-prefixes="a">

  <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

  <!-- Resolve embeds and produce a linkage table -->
  <xsl:template match="/">
    <out:asset-report version="1.0" generated-by="assets.xsl">
      <out:summary>
        <out:total-assets><xsl:value-of select="count(a:assets/a:asset)"/></out:total-assets>
        <out:total-embeds><xsl:value-of select="count(a:assets/a:embed)"/></out:total-embeds>
      </out:summary>

      <out:linkage-table>
        <xsl:for-each select="a:assets/a:asset">
          <out:entry>
            <xsl:attribute name="id"><xsl:value-of select="@id"/></xsl:attribute>
            <xsl:attribute name="name"><xsl:value-of select="@name"/></xsl:attribute>
            <xsl:attribute name="type"><xsl:value-of select="@type"/></xsl:attribute>
            <xsl:attribute name="linkage"><xsl:value-of select="@linkage"/></xsl:attribute>
            <xsl:attribute name="path"><xsl:value-of select="@path"/></xsl:attribute>
            <xsl:attribute name="embedded-in">
              <xsl:for-each select="../a:embed[@asset=current()/@id]">
                <xsl:if test="position() &gt; 1">, </xsl:if>
                <xsl:value-of select="@class"/>
                <xsl:text>.</xsl:text>
                <xsl:value-of select="@property"/>
              </xsl:for-each>
            </xsl:attribute>
          </out:entry>
        </xsl:for-each>
      </out:linkage-table>
    </out:asset-report>
  </xsl:template>

</xsl:stylesheet>
