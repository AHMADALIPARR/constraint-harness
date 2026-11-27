<?xml version="1.0" encoding="UTF-8"?>
<!-- Copyright (C) 2026 AHMADALIPARR
     SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001 -->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:f="urn:as3:ir:functions"
  xmlns:out="urn:as3:out:functions"
  exclude-result-prefixes="f">

  <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

  <!-- Normalise function IR: expand qnames, count params, flag statics -->
  <xsl:template match="/">
    <out:functions version="1.0" generated-by="functions.xsl">
      <xsl:apply-templates select="f:functions/f:function"/>
    </out:functions>
  </xsl:template>

  <xsl:template match="f:function">
    <out:function>
      <xsl:attribute name="id"><xsl:value-of select="@id"/></xsl:attribute>
      <xsl:attribute name="name"><xsl:value-of select="@name"/></xsl:attribute>
      <xsl:attribute name="qname"><xsl:value-of select="@qname"/></xsl:attribute>
      <xsl:attribute name="visibility"><xsl:value-of select="@visibility"/></xsl:attribute>
      <xsl:attribute name="static"><xsl:value-of select="@static"/></xsl:attribute>
      <xsl:attribute name="param-count">
        <xsl:value-of select="count(f:params/f:param)"/>
      </xsl:attribute>
      <xsl:attribute name="has-optional">
        <xsl:value-of select="boolean(f:params/f:param[@optional='true'])"/>
      </xsl:attribute>

      <out:signature>
        <xsl:value-of select="@visibility"/>
        <xsl:text> </xsl:text>
        <xsl:if test="@static='true'">static </xsl:if>
        <xsl:value-of select="@name"/>
        <xsl:text>(</xsl:text>
        <xsl:for-each select="f:params/f:param">
          <xsl:if test="position() &gt; 1">, </xsl:if>
          <xsl:value-of select="@name"/>
          <xsl:text>:</xsl:text>
          <xsl:value-of select="@type"/>
          <xsl:if test="@optional='true'">?</xsl:if>
        </xsl:for-each>
        <xsl:text>):</xsl:text>
        <xsl:value-of select="f:return/@type"/>
      </out:signature>

      <xsl:copy-of select="f:body"/>
      <xsl:copy-of select="f:annotations"/>
    </out:function>
  </xsl:template>

</xsl:stylesheet>
