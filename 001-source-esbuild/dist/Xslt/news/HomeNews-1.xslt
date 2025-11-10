<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ZoneList">
		<xsl:apply-templates select="Zone"></xsl:apply-templates>
	</xsl:template>

	<xsl:template match="Zone">
		<xsl:if test="position() = 1">
			<section class="section-about section-py overflow-hidden relative after:content-[''] after:block after:absolute after:inset-0 after:backdrop-blur-xl after:z-1 after:xl:hidden">
				<div class="container">
					<div class="block-about flex flex-col items-start gap-base relative z-2">
						<h2 class="about-title title-section title-40-full">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</h2>
						<div class="block-content w-6/12 -lg:w-full">
							<p class="about-desc text-xl leading-[1.4]">
								<xsl:value-of select="Description" disable-output-escaping="yes"/>
							</p>
						</div>
						<ul class="list-stats grid grid-cols-4 -lg:grid-cols-2 w-full gap-base">
							<xsl:apply-templates select="News" mode="ZoneNews-1"></xsl:apply-templates>
						</ul>
						<a class="btn primary style-btn-tet hover" href="{Url}">
							<div class="block-content">
								<span>Giới thiệu</span>
								<i class="fa-regular fa-arrow-up-right"></i>
							</div>
						</a>
					</div>
				</div>
			</section>
		</xsl:if>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-1">
		<li class="stats-item">
			<div class="stats-title block title-72 text-primary-1 font-bold pb-4 border-b border-utility-100 !leading-[1.15]">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</div>
			<div class="stats-content pt-4 text-xl line-clamp-2">
				<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
			</div>
		</li>
	</xsl:template>

</xsl:stylesheet>