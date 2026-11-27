<?xml version="1.0" encoding="UTF-8"?>
<!-- Copyright (C) 2026 AHMADALIPARR
     SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001 -->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:c="urn:as3:ir:classes"
  xmlns:f="urn:as3:ir:functions"
  xmlns:out="urn:as3:out:dispatch"
  exclude-result-prefixes="c f">

  <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

  <!-- Build a simple virtual-dispatch table from classes + functions -->
  <xsl:param name="functions-doc" select="'../ir/functions.xml'"/>

  <xsl:template match="/">
    <out:dispatch-tables version="1.0" generated-by="dispatch.xsl">
      <xsl:apply-templates select="c:classes/c:class"/>
    </out:dispatch-tables>
  </xsl:template>

  <xsl:template match="c:class">
    <out:vtable class="{@qname}" base="{@base}">
      <xsl:for-each select="c:methods/c:method">
        <xsl:variable name="ref" select="@ref"/>
        <xsl:variable name="fn" select="document($functions-doc)/f:functions/f:function[@id=$ref]"/>
        <out:slot>
          <xsl:attribute name="name"><xsl:value-of select="$fn/@name"/></xsl:attribute>
          <xsl:attribute name="qname"><xsl:value-of select="$fn/@qname"/></xsl:attribute>
          <xsl:attribute name="visibility"><xsl:value-of select="$fn/@visibility"/></xsl:attribute>
          <xsl:attribute name="static"><xsl:value-of select="$fn/@static"/></xsl:attribute>
          <xsl:attribute name="function-id"><xsl:value-of select="$ref"/></xsl:attribute>
        </out:slot>
      </xsl:for-each>
    </out:vtable>
  </xsl:template>

</xsl:stylesheet>
