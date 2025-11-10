<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ZoneList">
		<section class="section-news section-py relative overflow-hidden bg-utility-50 after:content-[''] after:absolute after:inset-0 after:z-1 after:backdrop-blur-sm after:hidden -lg:after:block">
			<div class="container">
				<div class="news flex flex-col gap-base relative z-2">
					<div class="news-top flex-between flex-wrap gap-base">
						<h2 class="featured-tile title-section title-40-full">
							<xsl:value-of select="ModuleTitle"/>
						</h2>
						<a class="btn primary style-btn-tet hover" href="/tin-tuc-su-kien/tin-tuc/tin-moi">
							<div class="block-content">
								<span>Xem tất cả</span>
								<i class="fa-regular fa-arrow-up-right"></i>
							</div>
						</a>
					</div>
					<div class="menu-news">
						<div class="swiper-column-auto featured-menu relative">
							<div class="swiper border-b border-utility-200">
								<ul class="swiper-wrapper featured-menu-list"  data-toggle="tab-news" data-target="#newsTab">
									<xsl:apply-templates select="Zone" mode="Tab"></xsl:apply-templates>
								</ul>
							</div>
							<div class="bg-btn absolute flex justify-end top-1/2 z-3 -translate-y-1/2 right-0 w-[100px] bg-[linear-gradient(to_right,rgba(246,246,246,0.2),rgba(246,246,246,1)70%)]">
								<button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 btn-next w-7.5 h-7.5 -md:w-[25px] -md:h-[25px] !text-xs bg-primary-1">
									<i class="fa-regular fa-angle-right text-white"></i>
								</button>
							</div>
						</div>
					</div>
					<div class="block-news" id="tab-news-{ZoneId}">
						<div class="swiper-column-auto auto-3-column relative">
							<div class="swiper">
								<div class="swiper-wrapper !flex-nowrap w-auto">
									<xsl:apply-templates select="Zone[1]" mode="Content"></xsl:apply-templates>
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
	</xsl:template>

	<xsl:template match="Zone" mode="Tab">
		<li class="item swiper-slide featured-menu-item !w-auto !mr-0 false">
			<xsl:if test="position() = 1">
				<xsl:attribute name="class">
					<xsl:text>item swiper-slide featured-menu-item !w-auto !mr-0 active</xsl:text>
				</xsl:attribute>
			</xsl:if>
			<a class="py-1.75 border-b-[2px] border-transparent text-base text-utility-700 font-bold whitespace-nowrap transition-500 select-none hover:border-primary-1 hover:text-primary-1" href="#" data-href="{Url}">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</a>
		</li>
	</xsl:template>

	<xsl:template match="Zone" mode="Content">
		<xsl:apply-templates select="News"></xsl:apply-templates>
	</xsl:template>

	<xsl:template match="News">
		<div class="swiper-slide">
			<div class="news-item">
				<div class="news-thumb">
					<a class="img-ratio ratio:pt-[292_440]" href="#!">
						<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
					</a>
				</div>
				<div class="news-info mt-5">
					<div class="news-date flex-y-center gap-x-4.75">
						<svg class="stroke-utility-500 w-3.75 h-3.w-3.75" width="14" height="16" viewBox="0 0 14 16" fill="none" xmlns="http://www.w3.org/2000/svg">
							<path d="M5 1V2H9V1C9 0.46875 9.4375 0 10 0C10.5312 0 11 0.46875 11 1V2H12.5C13.3125 2 14 2.6875 14 3.5V5H0V3.5C0 2.6875 0.65625 2 1.5 2H3V1C3 0.46875 3.4375 0 4 0C4.53125 0 5 0.46875 5 1ZM0 6H14V14.5C14 15.3438 13.3125 16 12.5 16H1.5C0.65625 16 0 15.3438 0 14.5V6ZM2.5 8C2.21875 8 2 8.25 2 8.5V11.5C2 11.7812 2.21875 12 2.5 12H5.5C5.75 12 6 11.7812 6 11.5V8.5C6 8.25 5.75 8 5.5 8H2.5Z" fill="#818181"></path>
						</svg>
						<span class="date-content text-2xl -md:text-[16px] font-bold text-utility-500">
							<xsl:value-of select="CreatedDate" disable-output-escaping="yes"/>
						</span>
					</div>
					<h3 class="news-name text-2xl -md:text-[18px] font-bold leading-[1.24] line-clamp-2 mt-2">
						<a href="{Url}">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</a>
					</h3>
				</div>
			</div>
		</div>
	</xsl:template>

</xsl:stylesheet>