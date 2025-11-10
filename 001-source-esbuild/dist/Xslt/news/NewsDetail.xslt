<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/NewsDetail">
		<section class="section-detailNew section-py">
			<div class="container">
				<div class="detailNews grid grid-cols-12 gap-base">
					<div class="detailNews-main md:col-start-2 md:col-end-12 -md:col-span-12 flex flex-col gap-y-7.5">
						<h1 class="detailNews-title title-40-full">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</h1>
						<div class="detailNews-desc flex items-center gap-x-5 after:content-[''] after:grow after:border-b after:border-primary-2">
							<span class="detailNews-poster text-lg text-primary-2">
								<xsl:value-of select="ZoneTitle" disable-output-escaping="yes"/>
							</span>
							<div class="detailNews-date flex items-center gap-x-2">
								<svg class="w-6 h-5" viewBox="0 0 16 18" fill="none" xmlns="http://www.w3.org/2000/svg">
									<path d="M5.625 1.125V2.25H10.125V1.125C10.125 0.527344 10.6172 0 11.25 0C11.8477 0 12.375 0.527344 12.375 1.125V2.25H14.0625C14.9766 2.25 15.75 3.02344 15.75 3.9375V5.625H0V3.9375C0 3.02344 0.738281 2.25 1.6875 2.25H3.375V1.125C3.375 0.527344 3.86719 0 4.5 0C5.09766 0 5.625 0.527344 5.625 1.125ZM0 6.75H15.75V16.3125C15.75 17.2617 14.9766 18 14.0625 18H1.6875C0.738281 18 0 17.2617 0 16.3125V6.75ZM2.8125 9C2.49609 9 2.25 9.28125 2.25 9.5625V12.9375C2.25 13.2539 2.49609 13.5 2.8125 13.5H6.1875C6.46875 13.5 6.75 13.2539 6.75 12.9375V9.5625C6.75 9.28125 6.46875 9 6.1875 9H2.8125Z" fill="#818181"></path>
								</svg>
								<span class="text-lg text-utility-500">
									<xsl:value-of select="CreatedDate" disable-output-escaping="yes"/>
								</span>
							</div>
						</div>
						<div class="detailNews-main format-content">
							<xsl:value-of select="FullContent" disable-output-escaping="yes"/>
						</div>
					</div>
				</div>
			</div>
		</section>
		<xsl:if test="count(NewsOther)>0">
			<section class="section-related-news section-py relative overflow-hidden bg-utility-50">
				<div class="container">
					<div class="related-news flex flex-col gap-base relative z-2">
						<div class="related-news-top flex-between flex-wrap gap-base">
							<h2 class="featured-tile title-40-full text-primary-1 font-bold">Tin tức liên quan</h2>
							<!--<a class="btn primary hover" href="">
								<div class="block-content">
									<span>Xem tất cả</span>
									<i class="fa-regular fa-arrow-up-right"></i>
								</div>
							</a>-->
						</div>
						<div class="block-related-news">
							<div class="swiper-column-auto auto-3-column relative">
								<div class="swiper">
									<div class="swiper-wrapper !flex-nowrap w-auto">
										<xsl:apply-templates select="NewsOther"></xsl:apply-templates>
									</div>
								</div>
								<div class="wrap-button-slide in-static">
									<button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 btn-prev">
										<i class="fa-regular fa-angle-left text-white"></i>
									</button>
									<button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 btn-next">
										<i class="fa-regular fa-angle-right text-white"></i>
									</button>
								</div>
							</div>
						</div>
					</div>
				</div>
			</section>
		</xsl:if>
	</xsl:template>

	<xsl:template match="NewsOther">
		<div class="swiper-slide">
			<div class="news-item">
				<div class="news-thumb">
					<a class="img-ratio ratio:pt-[292_440]" href="#!">
						<xsl:attribute name="href">
							<xsl:value-of select="Url"></xsl:value-of>
						</xsl:attribute>
						<xsl:attribute name="target">
							<xsl:value-of select="Target"></xsl:value-of>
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
							<xsl:value-of select="CreatedDate"></xsl:value-of>
						</span>
					</div>
					<h3 class="news-name text-2xl -md:text-[18px] font-bold leading-[1.24] line-clamp-2 mt-2">
						<a href="#!">
							<xsl:attribute name="href">
								<xsl:value-of select="Url"></xsl:value-of>
							</xsl:attribute>
							<xsl:attribute name="target">
								<xsl:value-of select="Target"></xsl:value-of>
							</xsl:attribute>
							<xsl:value-of select="Title"></xsl:value-of>
						</a>
					</h3>
				</div>
			</div>
		</div>
	</xsl:template>


</xsl:stylesheet>