<?xml version="1.0" encoding="UTF-8"?>
<!-- Copyright (C) 2026 AHMADALIPARR
     SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001 -->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:f="urn:as3:ir:functions"
  xmlns:c="urn:as3:ir:classes"
  xmlns:out="urn:as3:out:patterns"
  exclude-result-prefixes="f c">

  <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

  <!-- Detect simple structural patterns in the IR -->
  <xsl:template match="/">
    <out:patterns version="1.0" generated-by="patterns.xsl">
      <out:factory-methods>
        <xsl:for-each select="document('../ir/functions.xml')/f:functions/f:function[f:body/f:switch]">
          <out:factory id="{@id}" qname="{@qname}" name="{@name}"/>
        </xsl:for-each>
      </out:factory-methods>

      <out:event-handlers>
        <xsl:for-each select="document('../ir/functions.xml')/f:functions/f:function[contains(@name,'on') or contains(@name,'Handler') or contains(@name,'Listener')]">
          <out:handler id="{@id}" qname="{@qname}" name="{@name}"/>
        </xsl:for-each>
      </out:event-handlers>

      <out:final-classes>
        <xsl:for-each select="document('../ir/classes.xml')/c:classes/c:class[@isFinal='true']">
          <out:class id="{@id}" qname="{@qname}"/>
        </xsl:for-each>
      </out:final-classes>

      <out:static-methods>
        <xsl:for-each select="document('../ir/functions.xml')/f:functions/f:function[@static='true']">
          <out:method id="{@id}" qname="{@qname}"/>
        </xsl:for-each>
      </out:static-methods>
    </out:patterns>
  </xsl:template>

</xsl:stylesheet>
