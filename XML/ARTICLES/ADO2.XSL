<?xml version="1.0"?>
<!--    XSL Stylesheet using Microsoft's context() proprietary extension 
    for joining between two sets of data.

    Copyright (c) ThunderMain Ltd, 1999
    All rights reserved. Reproduction in whole or in part in any form or 
    medium without express written permission of ThunderMain Ltd is prohibited.    

    http://www.thundermain.com
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/TR/WD-xsl">

<xsl:template match="/">
<HTML>

  <HEAD>
    <TITLE>Contacts</TITLE>
    <STYLE>
BODY { margin-left: 10px;
       margin-right:10px;
       font-family:"Verdana", sans-serif;
       font-size:xx-small;
     }
table { border:none;
         font-size:x-small;
      }

td, th { background-color:rgb(255,223,190);
         border:none;
         margin:2px;
         padding:2px;
         text-align:left;
       }
th { background-color:rgb(255,170,87);
   }
    </STYLE>
  </HEAD>

  <BODY>
    <TABLE>
      <TR>
        <xsl:for-each select="xml/s:Schema/s:ElementType/s:attribute">
          <xsl:apply-templates select="/xml/s:Schema/s:AttributeType[@name=context()/@type]"/>
        </xsl:for-each>
      </TR>
      <xsl:apply-templates select="xml/rs:data//z:row" />
    </TABLE>
  </BODY>

</HTML>

</xsl:template>


<xsl:template match="s:AttributeType">
  <TH>
    <xsl:attribute name="TITLE">Data Type: <xsl:value-of select="s:datatype/@dt:type"/>
Maximum Length: <xsl:value-of select="s:datatype/@dt:maxLength"/></xsl:attribute>

    <xsl:value-of select="@name"/>
  </TH>
</xsl:template>


<xsl:template match="z:row" >
  <TR>
    <xsl:for-each select="/xml/s:Schema/s:AttributeType">
      <TD VALIGN="TOP">
        <xsl:value-of select="context(-2)/@*[nodeName()=context()/@name]"/>
      </TD>
    </xsl:for-each>
  </TR>

</xsl:template>


</xsl:stylesheet>