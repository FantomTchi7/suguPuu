<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl"
>
    <xsl:output method="xml" indent="yes"/>

    <xsl:template match="/">
		<strong>Näitame kõik nimed</strong>
		<ul>
			<xsl:for-each select="//inimene">
				<xsl:sort select="@sAasta" order="descending"/>
				<!--descending - suuremast väiksemani-->
				<li>
					<xsl:value-of select="nimi"/>,
					<xsl:value-of select="@sAasta"/>:
					<xsl:value-of select="concat(nimi, ', ', @sAasta)"/>, vanus:
					<xsl:value-of select="2025-@sAasta"/>
				</li>
			</xsl:for-each>
		</ul>
		
		<strong>Kõik andmed tabelina</strong>
		<table border="1">
			<th>Nimi</th>
			<th>Sünnipäev</th>
			<th>Vanus</th>
			<xsl:for-each select="//inimene">
				<tr>
					<td>
						<xsl:value-of select="nimi"/>
					</td>
					<td>
						<xsl:value-of select="@sAasta"/>
					</td>
					<td>
						<xsl:value-of select="2025-@sAasta"/>
					</td>
				</tr>
			</xsl:for-each>
		</table>

		<strong>Kõik andmed tabelina vanematega</strong>
		<table border="1">
			<th>Nimi</th>
			<th>Laps</th>
			<th>Lapsevanema vanus</th>
			<xsl:for-each select="//inimene">
				<tr>
					<td>
						<xsl:value-of select="../../nimi"/>
					</td>
					<td>
						<xsl:value-of select="nimi"/>
					</td>
					<td>
						<xsl:if test="../..">
							<xsl:value-of select="../../@sAasta - @sAasta"/>
						</xsl:if>
					</td>
				</tr>
			</xsl:for-each>
		</table>

		<strong>Iga inimese kohta näita mitmendal oma vanema sünniaastal ta sündis</strong>
		<ul>
			<xsl:for-each select="//inimene">
				<xsl:value-of select="nimi"/>
				<xsl:if test="../..">
					-lapsevanema vanus oli
					<xsl:value-of select="../../@sAasta - @sAasta"/> aastat vana
				</xsl:if>
			</xsl:for-each>
		</ul>

		<strong>
			<ol>
				<li>
					count() - kogus/üldkogus<br/>
					<xsl:value-of select="count(inimene//nimi)"/>
				</li>
				<li>
					substring() - eralda kolm esimest tähte nimest<br/>
					<xsl:for-each select="//inimene">
						<xsl:value-of select="substring(nimi, 0, 3)"/> | 
					</xsl:for-each>
				</li>
				<li>
					substring() - eralda kolm viimast tähte nimest<br/>
					<xsl:for-each select="//inimene">
						<xsl:value-of select="substring(nimi, string-length(nimi)-2, 3)"/> | 
					</xsl:for-each>
				</li>
				<li>
					starts with<br/>
					<xsl:for-each select="//inimene[starts-with(nimi, 'E')]">
						<xsl:value-of select="nimi"/> | 
					</xsl:for-each>
				</li>
			</ol>
		</strong>
    </xsl:template>
</xsl:stylesheet>
