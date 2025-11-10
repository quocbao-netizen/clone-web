<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />
	<xsl:template match="/ZoneList">
		<xsl:apply-templates select="Zone"></xsl:apply-templates>
	</xsl:template>

	<xsl:template match="Zone">
		<xsl:if test="position() = 1">
			<section class="section-work-env section-py">
				<div class="container">
					<div class="work-env grid grid-cols-2 -md:grid-cols-1 gap-base">
						<xsl:apply-templates select="News" mode="ZoneNews-1"></xsl:apply-templates>
					</div>
				</div>
			</section>
		</xsl:if>
		<xsl:if test="position() = 2">
			<section class="section-work-features section-py bg-primary-1">
				<div class="container">
					<div class="work-features">
						<h2 class="work-features-title title-40 text-center text-white font-bold">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</h2>
						<div class="block-work-features-list mt-10">
							<div class="swiper-column-auto auto-4-column">
								<div class="swiper">
									<ul class="swiper-wrapper list-work-features">
										<xsl:apply-templates select="News" mode="ZoneNews-2"></xsl:apply-templates>
									</ul>
								</div>
							</div>
						</div>
					</div>
				</div>
			</section>
		</xsl:if>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-1">
		<div class="work-env-content flex items-center md:pr-20">
			<div>
				<h2 class="title title-40-full">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</h2>
				<p class="content mt-10 text-xl">
					<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
				</p>
			</div>
		</div>
		<div class="work-env-img">
			<div class="img-ratio ratio:pt-[786_980]">
				<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
			</div>
		</div>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-2">
		<li class="swiper-slide work-features-item flex flex-col gap-y-3 items-center px-5 py-10 bg-white">
			<div class="icon">
				<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
			</div>
			<h3 class="title title-24 text-primary-1 font-bold leading-[1.35]">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</h3>
			<div class="desc text-xl text-center line-clamp-7 leading-[1.4]">
				<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
			</div>
		</li>
	</xsl:template>
	
</xsl:stylesheet>
