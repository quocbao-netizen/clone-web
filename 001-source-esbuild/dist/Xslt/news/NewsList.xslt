<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/NewsList">
		<ul class="list-news grid grid-cols-3 -md:grid-cols-2 -sm:grid-cols-1 gap-base">
			<xsl:apply-templates select="News"></xsl:apply-templates>
		</ul>
	</xsl:template>

	<xsl:template match="News">
		<div class="news-item">
			<div class="news-thumb">
				<a class="img-ratio ratio:pt-[292_440]" href="#!">
					<xsl:attribute name="href">
						<xsl:value-of select="Url"></xsl:value-of>
					</xsl:attribute>
					<xsl:attribute name="target">
						<xsl:value-of select="Target"></xsl:value-of>
					</xsl:attribute>
					<xsl:attribute name="title">
						<xsl:value-of select="Title"></xsl:value-of>
					</xsl:attribute>
					<img class="lozad undefined" data-src="./img/news/news-1.svg" alt="">
						<xsl:attribute name="data-src">
							<xsl:value-of select="ImageUrl"></xsl:value-of>
						</xsl:attribute>
						<xsl:attribute name="alt">
							<xsl:value-of select="Title"></xsl:value-of>
						</xsl:attribute>
					</img>
				</a>
			</div>
			<div class="news-info mt-5">
				<div class="news-date flex-y-center gap-x-4.75">
					<svg class="stroke-utility-500 w-3.75 h-3.w-3.75" width="14" height="16" viewBox="0 0 14 16" fill="none" xmlns="http://www.w3.org/2000/svg">
						<path d="M5 1V2H9V1C9 0.46875 9.4375 0 10 0C10.5312 0 11 0.46875 11 1V2H12.5C13.3125 2 14 2.6875 14 3.5V5H0V3.5C0 2.6875 0.65625 2 1.5 2H3V1C3 0.46875 3.4375 0 4 0C4.53125 0 5 0.46875 5 1ZM0 6H14V14.5C14 15.3438 13.3125 16 12.5 16H1.5C0.65625 16 0 15.3438 0 14.5V6ZM2.5 8C2.21875 8 2 8.25 2 8.5V11.5C2 11.7812 2.21875 12 2.5 12H5.5C5.75 12 6 11.7812 6 11.5V8.5C6 8.25 5.75 8 5.5 8H2.5Z" fill="#818181"></path>
					</svg>
					<span class="date-content text-2xl -md:text-[16px] font-bold text-utility-500">
						<xsl:value-of select="CreatedDate" disable-output-escaping="yes"></xsl:value-of>
					</span>
				</div>
				<h3 class="news-name text-2xl -md:text-[18px] font-bold leading-[1.24] line-clamp-2 mt-2">
					<a href="{Url}">
						<xsl:value-of select="Title" disable-output-escaping="yes"></xsl:value-of>
					</a>
					<xsl:value-of select="EditLink" disable-output-escaping="yes"></xsl:value-of>
				</h3>
			</div>
		</div>
	</xsl:template>
</xsl:stylesheet>