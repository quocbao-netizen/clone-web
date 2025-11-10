<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ZoneList">
		<xsl:apply-templates select="Zone"></xsl:apply-templates>
	</xsl:template>

	<xsl:template match="Zone">
		<xsl:if test="position() = 2">
			<section class="section-service relative overflow-hidden bg-primary-1">
				<div class="service flex -xl:flex-col">
					<div class="service-content text-white relative xl:rem:pl-[260px] xl:rem:pr-[72px] -xl:p-[20px_15px] xl:rem:pt-[185px] shrink-0 grow-0 basis-[calc((620/1920)*100%)] z-2">
						<h2 class="service-content-title title-40 font-bold">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</h2>
						<p class="service-content-desc mt-6.5 text-xl leading-[1.4]">
							<xsl:value-of select="Description" disable-output-escaping="yes"/>
						</p>
					</div>
					<div class="block-service relative z-2 flex-[0_0_100%] xl:flex-[0_0_calc((1300/1920)*100%)]">
						<div class="swiper-column-auto">
							<div class="swiper">
								<div class="swiper-wrapper">
									<xsl:apply-templates select="News" mode="ZoneNews-3"></xsl:apply-templates>
								</div>
							</div>
						</div>
					</div>
				</div>
			</section>
		</xsl:if>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-3">
		<div class="swiper-slide !mr-0 !w-[calc(100%/1.61)] md:!w-[calc(100%/2.61)] lg:!w-[calc(100%/3.61)] relative group">
			<div class="service-thumb img-ratio ratio:pt-[810_360]">
				<img class="lozad transition-500 group-hover:scale-105" data-src="{ImageUrl}" alt="{Title}"/>
			</div>
			<div class="services-info absolute bottom-0 left-0 flex flex-col justify-end items-start gap-y-5 w-full h-[40%] py-10 px-8 bg-[linear-gradient(to_bottom,rgba(0,79,43,0),#004F2B)]">
				<div class="title text-2xl text-white font-bold ">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</div>
				<a class="btn primary hover !bg-transparent" href="{Url}">
					<div class="block-content">
						<span>Khám phá thêm</span>
						<i class="fa-regular fa-arrow-up-right"></i>
					</div>
				</a>
			</div>
		</div>
	</xsl:template>

</xsl:stylesheet>