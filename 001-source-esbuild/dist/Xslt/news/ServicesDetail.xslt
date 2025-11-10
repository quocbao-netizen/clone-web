<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/NewsDetail">
		<section class="section-detail-service">
			<div class="detail-service flex justify-between -lg:flex-col -lg:gap-y-[24px]">
				<div class="detail-service-content flex-[0_0_calc((860/1920)*100%)] rem:pl-[260px] -xl:rem:pl-[125px] rem:pt-[62px] -lg:!px-4 pb-3 ">
					<h2 class="service-title title-40-full">
						<xsl:value-of select="Title" disable-output-escaping="yes"/>
						<xsl:value-of select="EditLink" disable-output-escaping="yes"></xsl:value-of>
					</h2>
					<p class="service-subdesc mt-10 text-xl font-bold">
						<xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
					</p>
					<p class="service-desc mt-5 text-xl leading-[1.4]">
						<xsl:value-of select="FullContent" disable-output-escaping="yes"/>
					</p>
				</div>
				<div class="detail-service-img flex-[0_0_calc((960/1920)*100%)]">
					<a class="img-ratio ratio:pt-[514_960]" href="#">
						<img class="lozad hover:scale-110" data-src="{NewsImages[1]/ImageUrl}" alt="{Title}"/>
					</a>
				</div>
			</div>
		</section>
		<xsl:if test="count(NewsOther) > 0">
			<section class="section-other-services section-py bg-utility-50 relative overflow-hidden">
				<div class="container">
					<div class="other-services flex flex-col gap-base relative z-2">
						<div class="other-services-top flex-between flex-wrap gap-base">
							<h2 class="other-services-tile title-40-full">Dịch vụ khác </h2>
							<!--<a class="btn primary hover" href="">
						  <div class="block-content">
							  <span>Xem tất cả</span>
							  <i class="fa-regular fa-arrow-up-right"></i>
						  </div>
					  </a>-->
						</div>
						<div class="swiper-column-auto auto-3-column relative ">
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
			</section>
		</xsl:if>
	</xsl:template>

	<xsl:template match="NewsOther">
		<div class="swiper-slide other-services-item group p-3 bg-white border border-utility-100 shadow-[4px_4px_40px_rgba(0,0,0,0.04)] transition-300 hover:border-primary-1">
			<div class="other-services-thumb">
				<a class="img-ratio ratio:pt-[234_416]" href="#!">
					<img class="lozad !transition-300 group-hover:scale-110" data-src="{ImageUrl}" alt="{Title}"/>
				</a>
			</div>
			<div class="other-services-content flex flex-col items-start gap-y-5 py-8 px-5">
				<span class="other-service-name text-2xl font-bold leading-[1.35]">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</span>
				<a class="btn primary hover" href="{Url}">
					<div class="block-content">
						<span>Xem thêm</span>
						<i class="fa-regular fa-arrow-up-right"></i>
					</div>
				</a>
			</div>
		</div>
	</xsl:template>

</xsl:stylesheet>