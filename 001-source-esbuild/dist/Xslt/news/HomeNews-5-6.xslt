<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ZoneList">
		<xsl:apply-templates select="Zone"></xsl:apply-templates>
	</xsl:template>

	<xsl:template match="Zone">
		<xsl:if test="position() = 3">
			<section class="section-presence pt-30 pb-7.5 relative overflow-hidden">
				<div class="presence flex relative z-2 -xl:flex-col -xl:px-[15px]">
					<div class="presence-nation xl:rem:pl-[260px] xl:pr-2.5 xl:flex-[0_0_calc((690/1920)*100%)] -xl:w-full">
						<h2 class="presence-nation-title title-section title-40-full pb-3 border-b border-primary-1">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</h2>
						<ul class="presence-nation-list grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-2 gap-x-5 gap-y-4 pt-4">
							<xsl:apply-templates select="News" mode="ZoneNews-5"></xsl:apply-templates>
						</ul>
					</div>
					<div class="presence-block-map xl:flex-[0_0_calc((1230/1920)*100%)] -xl:w-full xl:rem:pr-[92px]">
						<div class="presence-map img-full">
							<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
						</div>
					</div>
				</div>
			</section>
		</xsl:if>
		<xsl:if test="position() = 6">
			<section class="section-partner section-py bg-utility-50 relative overflow-hidden">
				<div class="container">
					<div class="partner-list relative z-2">
						<div class="swiper-column-auto auto-6-column relative">
							<div class="swiper">
								<div class="swiper-wrapper">
									<xsl:apply-templates select="News" mode="ZoneNews-6"></xsl:apply-templates>
								</div>
							</div>
							<div class="wrap-button-slide in-static">
								<button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 btn-prev !translate-y-0 !top-13">
									<i class="fa-regular fa-angle-left text-white"></i>
								</button>
								<button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 btn-next !translate-y-0 !top-13">
									<i class="fa-regular fa-angle-right text-white"></i>
								</button>
							</div>
						</div>
					</div>
				</div>
			</section>
		</xsl:if>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-5">
		<li class="item flex-y-center gap-x-3 py-1.75">
			<div class="presence-nation-img w-10">
				<div class="img-ratio">
					<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
				</div>
			</div>
			<span class="content text-lg capitalize">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</span>
		</li>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-6">
		<div class="swiper-slide group">
			<div class="partner-thumb img-ratio ratio:pt-[120_200] border border-transparent transition-500 group-hover:hover:border-primary-1">
				<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
			</div>
			<div class="partner-info pt-4 text-center text-lg leading-[1.4] text-utility-950 transition-500 group-hover:text-primary-1 line-clamp-2">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</div>
		</div>
	</xsl:template>

</xsl:stylesheet>