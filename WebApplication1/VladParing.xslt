<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl"
>
    <xsl:output method="xml" indent="yes"/>

	<xsl:template match="/">
		<strong>Kõik andmed</strong>
		<ul>
			<xsl:apply-templates select="inimene"/>
		</ul>
	</xsl:template>

	<xsl:template match="inimene">
		<li>
			<xsl:value-of select="nimi"/> - <xsl:value-of select="@sAasta"/><br/>
			<xsl:value-of select="aNimi"/><xsl:if test="lapsed/inimene"> - <xsl:value-of select="@aSAasta"/></xsl:if>
			<xsl:if test="lapsed/inimene">
				<ul>
					<xsl:apply-templates select="lapsed/inimene"/>
				</ul>
			</xsl:if>
		</li>
	</xsl:template>
</xsl:stylesheet>
