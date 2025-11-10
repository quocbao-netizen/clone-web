<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes"/>

	<xsl:template match="/BannerList">
		<section class="section-banner-secondary">
			<xsl:apply-templates select="Banner[1]"></xsl:apply-templates>
		</section>
	</xsl:template>

	<xsl:template match="Banner">
		<div class="banner-secondary img-ratio ratio:pt-[510_1920] -md:ratio:pt-[1_3]">
			<img class="lozad undefined" data-src="./img/banner-secondary-1.svg" alt="">
				<xsl:if test="Title != ''">
					<xsl:attribute name="alt">
						<xsl:value-of select="Title" disable-output-escaping="yes"/>
					</xsl:attribute>
				</xsl:if>
				<xsl:if test="ImageUrl != ''">
					<xsl:attribute name="data-src">
						<xsl:value-of select="ImageUrl" disable-output-escaping="yes"/>
					</xsl:attribute>
				</xsl:if>
			</img>
		</div>
	</xsl:template>
</xsl:stylesheet>