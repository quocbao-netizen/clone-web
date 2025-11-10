<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ZoneList">
		<section class="section-featured-products section-py bg-utility-50 relative overflow-hidden">
			<div class="container">
				<div class="featured flex flex-col gap-base relative z-2">
					<div class="featured-top flex-between flex-wrap gap-base">
						<h2 class="featured-tile title-section title-36 text-primary-1 font-bold">
							<xsl:value-of disable-output-escaping="yes" select="ModuleTitle"></xsl:value-of>
						</h2>
						<a class="btn primary style-btn-tet hover" href="/san-pham">
							<div class="block-content">
								<span>Xem tất cả</span>
								<i class="fa-regular fa-arrow-up-right"></i>
							</div>
						</a>
					</div>
					<div class="swiper-column-auto featured-menu relative">
						<div class="swiper border-b border-utility-200">
							<ul class="swiper-wrapper featured-menu-list" data-toggle="tab" data-target="#productTab">
								<xsl:apply-templates select="Zone" mode="Tab"></xsl:apply-templates>
							</ul>
						</div>
						<div class="bg-btn absolute flex justify-end top-1/2 z-3 -translate-y-1/2 right-0 w-[100px] bg-[linear-gradient(to_right,rgba(246,246,246,0.2),rgba(246,246,246,1)70%)]">
							<button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 btn-next w-7.5 h-7.5 -md:w-[25px] -md:h-[25px] !text-xs bg-primary-1">
								<i class="fa-regular fa-angle-right text-white"></i>
							</button>
						</div>
					</div>
					<div class="swiper-column-auto auto-4-column relative" id="tab-{ZoneId}">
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
		</section>
	</xsl:template>

	<xsl:template match="Zone" mode="Tab">
		<li class="item swiper-slide featured-menu-item !w-auto !mr-0 false">
			<xsl:if test="position() = 1">
				<xsl:attribute name="class">
					<xsl:text>item swiper-slide featured-menu-item !w-auto !mr-0 false active</xsl:text>
				</xsl:attribute>
			</xsl:if>
			<a class="py-1.75 border-b-[2px] border-transparent text-base text-utility-700 font-bold whitespace-nowrap transition-500 select-none hover:border-primary-1 hover:text-primary-1" href="#" data-href="{Url}">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</a>
		</li>
	</xsl:template>

	<xsl:template match="Zone" mode="Content">
		<xsl:apply-templates select="Product"></xsl:apply-templates>
	</xsl:template>

	<!--<xsl:template match="Zone" mode="Content">
		<div class="swiper-column-auto auto-4-column relative" id="tab-{ZoneId}">
			<div class="swiper">
				<div class="swiper-wrapper !flex-nowrap w-auto">
					<xsl:apply-templates select="Product"></xsl:apply-templates>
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
	</xsl:template>-->

	<xsl:template match="Product">
		<div class="swiper-slide">
			<div class="product-item flex flex-col h-full w-full relative bg-white border border-transparent transition-500 group hover:border-primary-2 undefined">
				<div class="product-tag absolute left-0 top-0 flex flex-col gap-y-2.75 p-5 z-1 items-start">
					<div class="update py-1.5 px-2 -md:py-1 -md:px-1.5 text-sm -md:text-[12px] text-white bg-primary-1">Mới</div>
					<div class="discount py-1.5 px-2 -md:py-1 -md:px-1.5 text-sm -md:text-[12px] text-white bg-primary-2">Giảm 12%</div>
				</div>
				<div class="product-thumb">
					<a class="img-ratio" href="{Url}">
						<img class="lozad " data-src="./img/product/product-1.svg" alt="">
							<xsl:attribute name="data-src">
								<xsl:value-of select="ImageUrl" disable-output-escaping="yes"/>
							</xsl:attribute>
							<xsl:attribute name="alt">
								<xsl:value-of select="Title" disable-output-escaping="yes"/>
							</xsl:attribute>
						</img>
					</a>
				</div>
				<div class="product-info flex-1 flex justify-between flex-col items-start gap-y-3 p-6 pt-5">
					<div class="flex flex-col gap-y-3">
						<h3 class="product-name text-xl text-utility-950 font-bold line-clamp-2 leading-[1.4] transition- group-hover:text-primary-2">
							<a href="{Url}">
								<xsl:value-of select="Title" disable-output-escaping="yes"/>
							</a>
						</h3>
						<div class="price flex-between flex-wrap gap-y-3 w-full">
							<div class="price-new text-xl text-primary-2">
								<xsl:value-of select="Price" disable-output-escaping="yes"/>
							</div>
							<xsl:if test="OldPrice != ''">
								<div class="price-old text-sm text-utility-300 line-through">
									<xsl:value-of select="OldPrice" disable-output-escaping="yes"/>
								</div>
							</xsl:if>
						</div>
					</div>
					<a class="btn primary bd-green btn-md btn-secondary mt-5" href="#" onclick="AjaxCart.addproducttocart_catalog(this);return false;" data-productid="{ProductId}">
						<div class="block-content">
							<span>Thêm vào giỏ hàng</span>
							<i class="fa-regular fa-cart-plus"></i>
						</div>
					</a>
				</div>
			</div>
		</div>
	</xsl:template>

</xsl:stylesheet>