<?xml version="1.0" encoding="UTF-8"?>
<!-- Copyright (C) 2026 AHMADALIPARR
     SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001 -->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:a="urn:as3:ir:assertions"
  xmlns:out="urn:as3:out:assertions"
  exclude-result-prefixes="a">

  <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

  <!-- Classify and summarise assertions -->
  <xsl:template match="/">
    <out:assertion-report version="1.0" generated-by="assertions.xsl">
      <out:summary>
        <out:total><xsl:value-of select="count(a:assertions/a:assertion)"/></out:total>
        <out:errors><xsl:value-of select="count(a:assertions/a:assertion[@severity='error'])"/></out:errors>
        <out:warnings><xsl:value-of select="count(a:assertions/a:assertion[@severity='warning'])"/></out:warnings>
      </out:summary>

      <out:by-severity>
        <out:errors>
          <xsl:apply-templates select="a:assertions/a:assertion[@severity='error']"/>
        </out:errors>
        <out:warnings>
          <xsl:apply-templates select="a:assertions/a:assertion[@severity='warning']"/>
        </out:warnings>
      </out:by-severity>
    </out:assertion-report>
  </xsl:template>

  <xsl:template match="a:assertion">
    <out:assertion id="{@id}" function="{@function}" severity="{@severity}">
      <out:condition><xsl:value-of select="a:condition"/></out:condition>
      <out:message><xsl:value-of select="a:message"/></out:message>
      <out:location line="{a:location/@line}" column="{a:location/@column}"/>
    </out:assertion>
  </xsl:template>

</xsl:stylesheet>
