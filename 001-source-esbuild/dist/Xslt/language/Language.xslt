<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes"/>

	<xsl:template match="/LanguageList">
		<ul>
			<xsl:value-of select="Language"></xsl:value-of>
		</ul>
	</xsl:template>

	<xsl:template match="Language">
		<li class="wpml-ls-item wpml-ls-current-language">
			<a href="#!">
				<xsl:attribute name="href">
					<xsl:value-of select="Url"></xsl:value-of>
				</xsl:attribute>
				<img class="lozad undefined" data-src="./img/language/vi.svg" alt="" >
					<xsl:attribute name="data-src">
						<xsl:value-of select="ImageUrl"></xsl:value-of>
					</xsl:attribute>
					<xsl:attribute name="alt">
						<xsl:value-of select="Title"></xsl:value-of>
					</xsl:attribute>
				</img>
				<span class="wpml-ls-native">
					<xsl:value-of select="Title"></xsl:value-of>
				</span>
			</a>
		</li>
	</xsl:template>
</xsl:stylesheet>