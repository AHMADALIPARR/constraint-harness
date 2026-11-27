<?xml version="1.0" encoding="UTF-8"?>
<!-- Copyright (C) 2026 AHMADALIPARR
     SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001 -->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:f="urn:as3:ir:functions"
  xmlns:c="urn:as3:ir:classes"
  xmlns:cl="urn:as3:ir:closures"
  xmlns:a="urn:as3:ir:assertions"
  xmlns:d="urn:as3:ir:dependencies"
  xmlns:as="urn:as3:ir:assets"
  xmlns:out="urn:as3:out:flat"
  exclude-result-prefixes="f c cl a d as">

  <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

  <!-- Produce a single flattened IR document for downstream tools -->
  <xsl:template match="/">
    <out:as3-ir version="1.0" generated-by="flatten.xsl">
      <out:meta>
        <out:functions-count>
          <xsl:value-of select="count(document('../ir/functions.xml')/f:functions/f:function)"/>
        </out:functions-count>
        <out:classes-count>
          <xsl:value-of select="count(document('../ir/classes.xml')/c:classes/c:class)"/>
        </out:classes-count>
        <out:closures-count>
          <xsl:value-of select="count(document('../ir/closures.xml')/cl:closures/cl:closure)"/>
        </out:closures-count>
        <out:assertions-count>
          <xsl:value-of select="count(document('../ir/assertions.xml')/a:assertions/a:assertion)"/>
        </out:assertions-count>
        <out:assets-count>
          <xsl:value-of select="count(document('../ir/assets.xml')/as:assets/as:asset)"/>
        </out:assets-count>
      </out:meta>

      <out:functions>
        <xsl:copy-of select="document('../ir/functions.xml')/f:functions/*"/>
      </out:functions>

      <out:classes>
        <xsl:copy-of select="document('../ir/classes.xml')/c:classes/*"/>
      </out:classes>

      <out:closures>
        <xsl:copy-of select="document('../ir/closures.xml')/cl:closures/*"/>
      </out:closures>

      <out:assertions>
        <xsl:copy-of select="document('../ir/assertions.xml')/a:assertions/*"/>
      </out:assertions>

      <out:dependencies>
        <xsl:copy-of select="document('../ir/dependencies.xml')/d:dependencies/*"/>
      </out:dependencies>

      <out:assets>
        <xsl:copy-of select="document('../ir/assets.xml')/as:assets/*"/>
      </out:assets>
    </out:as3-ir>
  </xsl:template>

</xsl:stylesheet>
