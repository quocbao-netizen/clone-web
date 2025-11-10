<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes"/>

	<xsl:template match="/BannerList">
		<xsl:if test="count(Banner) > 0">
			<section class="section-banner">
				<div class="swiper swiper-banner-main">
					<div class="icon-scroll-banner absolute bottom-[70px] left-1/2 -translate-x-1/2 z-3 md:hidden">
						<img class="lozad max-w-[60px] " data-src="./img/icon-scroll-banner.svg" alt="">
							<xsl:if test="Banner[1]/Title != ''">
								<xsl:attribute name="alt">
									<xsl:value-of select="Banner[1]/Title" disable-output-escaping="yes"/>
								</xsl:attribute>
							</xsl:if>
							<xsl:if test="Banner[1]/ImageUrl != ''">
								<xsl:attribute name="data-src">
									<xsl:value-of select="Banner[1]/ImageUrl" disable-output-escaping="yes"/>
								</xsl:attribute>
							</xsl:if>
						</img>
					</div>
					<div class="swiper-wrapper">
						<xsl:apply-templates select="Banner"></xsl:apply-templates>
					</div>
					<div class="container block-action-banner absolute md:top-1/2 -md:bottom-[52px] left-1/2 -translate-x-1/2 md:-translate-y-1/2 z-2 -md:flex -md:gap-x-[20px] md:hidden xl:block">
						<button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 swiper-banner-btn-prev md:absolute top-1/2 md:-translate-y-1/2 xl:rem:right-[calc(100%+48px)] ">
							<i class="fa-regular fa-angle-left text-white"></i>
						</button>
						<button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 swiper-banner-btn-next md:absolute top-1/2 md:-translate-y-1/2 xl:rem:left-[calc(100%+48px)] ">
							<i class="fa-regular fa-angle-right text-white"></i>
						</button>
					</div>
				</div>
			</section>
		</xsl:if>
	</xsl:template>

	<xsl:template match="Banner">
		<div class="swiper-slide relative before:content-[''] before:block before:absolute before:left-0 md:before:top-0 -md:before:bottom-0 md:before:h-full md:before:w-6/12 -md:before:w-full -md:before:h-2/6 md:before:bg-[linear-gradient(to_left,rgba(0,104,57,0),rgba(1,28,15,0.7))] -md:before:bg-[linear-gradient(to_bottom,rgba(0,104,57,0),rgba(1,28,15,0.7))] before:z-1">
			<a class="img-ratio md:ratio:pt-[800_1920] -md:p-0 -md:h-[calc(100vh-var(--header-height)-56px)]" href="#!">
				<img class="lozad undefined" data-src="./img/banner/banner-2.svg" alt="{Title}">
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
			</a>
			<div class="container absolute md:top-1/2 left-1/2 -md:bottom-[153px] -translate-x-1/2 md:-translate-y-1/2 z-2">
				<div class="block-content w-5/12 -lg:w-full ">
					<xsl:if test="Title != ''">
						<h2 class="content lg:title-48 text-[24px] font-extrabold text-white leading-[1.2]">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</h2>
					</xsl:if>
					<xsl:if test="Url != ''">
						<a class="btn primary style-btn-tet mt-10 -md:mt-[20px]" href="{Url}">
							<div class="block-content">
								<span>khám phá thêm</span>
								<i class="fa-regular fa-arrow-up-right"></i>
							</div>
						</a>
					</xsl:if>
				</div>
			</div>
		</div>
	</xsl:template>
</xsl:stylesheet>