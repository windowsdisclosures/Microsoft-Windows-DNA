<?xml version="1.0"?>
     
<xsl:stylesheet version="1.0" 
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html"/>

  <xsl:template match="/">     
    <HTML>
      <HEAD>
        <STYLE>
          BODY {margin:0}
          .bg {font:8pt Verdana; background-color:purple; color:white}
          H1 {font:bold 14pt Verdana; width:100%; margin-top:1em}
          .row {font:8pt Verdana; border-bottom:1px solid #CC88CC}
          .header {font:bold 9pt Verdana; cursor:hand; padding:2px; border:2px outset gray}
          .up {background-color:#DDFFDD;}
          .down {background-color:#FFDDDD;}
        </STYLE>
      </HEAD>
      
      <SCRIPT><xsl:comment><![CDATA[
        var sortField = null;
        var source = null;
        var stylesheet = null;
        function sort(field)
        {
          if (sortField) {
            sortField.setAttribute("select",field);
            var html = source.documentElement.transformNode(stylesheet);            
            LISTING.innerHTML = html;
          }
        }
      ]]></xsl:comment></SCRIPT>

      <SCRIPT for="window" event="onload"><xsl:comment><![CDATA[
         stylesheet = document.XSLDocument;
         source = document.XMLDocument;
         if (stylesheet)
             sortField = stylesheet.selectSingleNode("//xsl:sort");
      ]]></xsl:comment></SCRIPT>

      
      <BODY>
        <TABLE width="100%" cellspacing="0">
          <TR>
            <TD class="bg"/>
            <TD class="bg">
              <H1><xsl:value-of select="portfolio/description"/></H1>
              <DIV>Average change: 
              <B><xsl:value-of select="format-number(sum(/portfolio/stock/percent) 
                    div count(/portfolio/stock),'#.#')"/>%</B></DIV>
              <DIV>Total volume: 
              <B><xsl:value-of select="format-number(sum(/portfolio/stock/volume),'#')"/> million shares</B></DIV>
            </TD>
          </TR>
          <TR>
            <TD class="bg" width="120" valign="top">
              <P>Click on the column headers to sort by that field.</P>
              <P>Demonstration of custom formatting of data typed values and
              local reapplication of the stylesheet.</P>
              <P>Stocks losing more than 5% indicated in red.  Stocks gaining
              value indicated in green.</P>
            </TD>
            <TD class="bg" valign="top">
              <DIV id="LISTING"><xsl:apply-templates select="portfolio"/></DIV>
            </TD>
          </TR>
        </TABLE>    
      </BODY>
    </HTML>
  </xsl:template>
  <xsl:template match="portfolio">
    <TABLE STYLE="background-color:white">
      <THEAD>
        <TD width="200"><DIV class="header" onClick="sort('name')">Company</DIV></TD>
        <TD width="80"><DIV class="header" onClick="sort('symbol')">Symbol</DIV></TD>
        <TD width="80"><DIV class="header" onClick="sort('price')">Price</DIV></TD>
        <TD width="80"><DIV class="header" onClick="sort('change')">Change</DIV></TD>
        <TD width="80"><DIV class="header" onClick="sort('percent')">%Change</DIV></TD>
        <TD width="80"><DIV class="header" onClick="sort('volume')">Volume</DIV></TD>
      </THEAD>
      <xsl:apply-templates select="stock">
         <xsl:sort select="symbol"/>
      </xsl:apply-templates>
    </TABLE>
  </xsl:template>

   <xsl:template match="stock">
    <TR>
      <xsl:for-each select="change">
        <xsl:if test=". &gt; 0">
          <xsl:attribute name="class">up</xsl:attribute>
        </xsl:if>
      </xsl:for-each>
      <xsl:for-each select="percent">
        <xsl:if test=". &lt; -5">
          <xsl:attribute name="class">down</xsl:attribute>
        </xsl:if>
      </xsl:for-each>
      <TD><DIV class="row"><xsl:value-of select="name"/></DIV></TD>
      <TD><DIV class="row"><xsl:value-of select="symbol"/></DIV></TD>
      <TD><DIV class="row" STYLE="text-align:right"><xsl:apply-templates select="price"/></DIV></TD>
      <TD><DIV class="row" STYLE="text-align:right"><xsl:apply-templates select="change"/></DIV></TD>
      <TD><DIV class="row" STYLE="text-align:right"><xsl:apply-templates select="percent"/></DIV></TD>
      <TD><DIV class="row" STYLE="text-align:right"><xsl:apply-templates select="volume"/></DIV></TD>
    </TR>
  </xsl:template>

    
  <xsl:template match="price | change">
    $<xsl:value-of select="format-number(.,'0.00')"/>
  </xsl:template>
  
  <xsl:template match="percent">
    <xsl:if test=". &gt; 0">+</xsl:if>
    <xsl:value-of select="format-number(.,'0.0')"/>%
  </xsl:template>
  
  <xsl:template match="volume">
    <xsl:value-of select="format-number(. * 1000000,'#,###,###')"/>
  </xsl:template>
  
</xsl:stylesheet>
