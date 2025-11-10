<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ZoneList">
		<xsl:apply-templates select="Zone"></xsl:apply-templates>
	</xsl:template>

	<xsl:template match="Zone">
		<xsl:if test="position() = 1">
			<section class="section-introduce section-py">
				<div class="container">
					<div class="introduce grid grid-cols-12 gap-base ">
						<xsl:apply-templates select="News" mode="ZoneNews-1"></xsl:apply-templates>
					</div>
				</div>
			</section>
		</xsl:if>
		<xsl:if test="position() = 2">
			<section class="section-history section-py bg-primary-1">
				<div class="container">
					<div class="history">
						<h2 class="history-title title-40 text-white font-bold">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</h2>
						<div class="list-history mt-9">
							<div class="swiper-column-auto auto-3-column relative">
								<div class="swiper">
									<div class="swiper-wrapper">
										<xsl:apply-templates select="News" mode="ZoneNews-2"></xsl:apply-templates>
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
		<xsl:if test="position() = 3">
			<section class="section-vision-mission section-py !pb-0">
				<div class="container">
					<ul class="block-img-content grid grid-cols-1 md:grid-cols-2 lg:grid-cols-1 -lg:gap-base">
						<xsl:apply-templates select="News" mode="ZoneNews-3"></xsl:apply-templates>
					</ul>
				</div>
			</section>
		</xsl:if>
		<xsl:if test="position() = 4">
			<section class="section-core-values section-py">
				<div class="container">
					<div class="core-values">
						<h2 class="core-values-title title-40-full text-center">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</h2>
						<ul class="core-values-list grid grid-cols-4 -md:grid-cols-2 mt-10 gap-base">
							<xsl:apply-templates select="News" mode="ZoneNews-4"></xsl:apply-templates>
						</ul>
					</div>
				</div>
			</section>
		</xsl:if>
		<xsl:if test="position() = 5">
			<section class="section-commit section-py bg-primary-1">
				<div class="commit flex-between flex-wrap -lg:gap-base">
					<xsl:apply-templates select="News" mode="ZoneNews-5"></xsl:apply-templates>
				</div>
			</section>
		</xsl:if>
		<xsl:if test="position() = 6">
			<section class="section-partners-titles rem:pt-[138px] -md:rem:py-[40px] rem:pb-[70px]">
				<div class="container">
					<ul class="block-img-content grid grid-cols-1 md:grid-cols-2 lg:grid-cols-1 -lg:gap-base">
						<xsl:apply-templates select="News" mode="ZoneNews-6"></xsl:apply-templates>
					</ul>
				</div>
			</section>
		</xsl:if>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-1">
		<div class="introduce-content flex flex-col col-span-7 -lg:col-span-12">
			<div>
				<h2 class="introduce-title title-40-full">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</h2>
				<div class="introduce-dear inline-block mt-9 text-xl text-primary-2 font-bold leading-[1.4]">
					<span>
						<xsl:value-of select="SubTitle" disable-output-escaping="yes"/>
					</span>
				</div>
			</div>
			<div class="introduce-content-main flex-[1_1_0] mt-4.5 overflow-y-auto style-scroll">
				<div class="flex flex-col gap-y-5 text-xl leading-1.4">
					<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
				</div>
			</div>
		</div>
		<div class="introduce-img col-span-5 -lg:col-span-12">
			<div class="thumb img-ratio">
				<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"></img>
			</div>
		</div>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-2">
		<div class="swiper-slide history-item p-5 bg-white flex flex-col items-start gap-y-5">
			<div class="history-thumb w-full">
				<a class="img-ratio ratio:pt-[225_400]" href="{Url}">
					<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
				</a>
			</div>
			<div class="history-year inline-block px-5 py-2.5 rounded-full text-2xl font-bold text-white bg-primary-1">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</div>
			<div class="history-content text-xl line-clamp-3 leading-[1.4]">
				<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
			</div>
		</div>
	</xsl:template>

	<xsl:template match="News" mode="ZoneNews-3">
		<li class="block-img-content-item grid grid-cols-1 lg:grid-cols-2">
			<div class="block-img img-full">
				<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
			</div>
			<div class="block-content flex flex-col gap-base xl:px-16 bg-utility-50 xl:rem:py-[114px] -xl:p-10">
				<h2 class="title title-40 text-primary-1 font-bold">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</h2>
				<div class="main-content lg:flex-[1_1_0] pr-4 lg:overflow-y-auto style-scroll">
					<div class="flex flex-col gap-y-3 text-xl leading-1.4">	
						<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
					</div>
				</div>
			</div>
		</li>
	</xsl:template>	
	
	<xsl:template match="News" mode="ZoneNews-4">
		<li class="core-values-item">
			<div class="core-values-thumb">
				<a class="img-ratio ratio:pt-[400_321]" href="#!">
					<img class="lozad transition-transform ease-linear !duration-[0.7s] will-change-transform hover:scale-110" data-src="{ImageUrl}" alt="{Title}"/>
				</a>
			</div>
			<div class="core-values-info mt-8 pl-10 -lg:pl-5 border-l-2 border-primary-1">
				<div class="block-img w-12 -md:w-[38px]">
					<div class="img-ratio">
						<img class="lozad undefined" data-src="{ThumbnailUrl}" alt="{Title}"/>
					</div>
				</div>
				<a class="mt-5 text-[16px] md:text-[18px] lg:text-2xl  text-primary-1 font-bold leading-[1.35] line-clamp-2" href="{Url}">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</a>
			</div>
		</li>
	</xsl:template>	
	
	<xsl:template match="News" mode="ZoneNews-5">
		<div class="commit-slogan w-[calc((541/1920)*100%)] -lg:w-full lg:pl-20 -lg:px-[20px] flex flex-col gap-y-8">
			<div class="commit-slogan-count rem:text-[144px] text-primary-2 font-black ">
				<xsl:value-of select="SubTitle" disable-output-escaping="yes"/>
			</div>
			<div class="commit-slogan-title text-40 text-white font-bold leading-[1.25]">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</div>
			<div class="commit-slogan-main text-xl text-white">
				<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
			</div>
		</div>
		<ul class="list-commit w-[calc((1300/1920)*100%)] -lg:w-full grid grid-cols-2 -md:grid-cols-1 gap-5 lg:pr-20 -lg:px-[20px]">
			<xsl:apply-templates select="NewsAttributes" mode="ZoneNews-5"></xsl:apply-templates>
		</ul>
	</xsl:template>
	<xsl:template match="NewsAttributes" mode="ZoneNews-5">
		<li class="commit-item flex py-5 px-7.5 flex items-center gap-x-7.5 text-2xl font-bold rounded-lg bg-white">
			<span class="numerical-order">
				<xsl:value-of select="position()"/>
			</span>
			<span class="content">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</span>
		</li>
	</xsl:template>	
	
	<xsl:template match="News" mode="ZoneNews-6">
		<li class="block-img-content-item grid grid-cols-1 lg:grid-cols-2">
			<div class="block-img img-full">
				<img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
			</div>
			<div class="block-content flex flex-col gap-base xl:px-16 bg-utility-50 -xl:p-10">
				<h2 class="title title-40 text-primary-1 font-bold">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</h2>
				<div class="main-content lg:flex-[1_1_0] pr-4 lg:overflow-y-auto style-scroll">
					<div class="flex flex-col gap-y-3 text-xl leading-1.4">
						<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
					</div>
				</div>
			</div>
		</li>
	</xsl:template>
	
</xsl:stylesheet>