<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ProductDetail">
		<section class="section-detailPrd rem:pt-[110px]">
			<div class="container">
				<div class="detailPrd relative flex-between -lg:flex-col -lg:gap-base">
					<div class="detailPrd-banner w-[calc((720/1400)*100%)] -lg:flex-col-reverse -lg:w-full flex justify-between">
						<div class="product-banner-pagination w-[calc((100/720)*100%)] -lg:w-full lg:pb-5 -lg:pt-[20px]">
							<div class="flex-1 relative w-full h-full">
								<div class="swiper swiper-detail-product-thumb lg:absolute lg:left-0 lg:top-0 w-full h-full border-x border-utility-100" thumbsSlider="">
									<div class="swiper-wrapper">
										<xsl:apply-templates select="ProductImages" mode="thumbnail"></xsl:apply-templates>
									</div>
								</div>
							</div>
						</div>
						<div class="product-banner-main w-[calc((600/720)*100%)] -lg:w-full">
							<div class="swiper swiper-detail-product border border-utility-100">
								<div class="swiper-wrapper">
									<xsl:apply-templates select="ProductImages"></xsl:apply-templates>
								</div>
							</div>
						</div>
					</div>
					<div class="detailPrd-meta w-[calc((600/1400)*100%)] -lg:w-full flex flex-col gap-y-5">
						<div class="product-labels flex-between">
							<div class="flex gap-x-2.75">
								<xsl:if test="floor(ShowOption div 1) mod 2 = 1">
									<span class="badge-new p-1.5 bg-primary-1 text-sm text-white leading-[1.4]">Mới</span>
								</xsl:if>
								<xsl:if test="OldPrice != ''">
									<span class="badge-sale p-1.5 bg-primary-2 text-sm text-white leading-[1.4]">
										<xsl:choose>
											<xsl:when test="OldPriceDiscountPercentage!=''">
												<span class="product-item-discount">
													<xsl:text>Giảm </xsl:text>
													<xsl:value-of select="OldPriceDiscountPercentage"></xsl:value-of>
													<xsl:text>%</xsl:text>
												</span>
											</xsl:when>
											<xsl:when test="DiscountPercentage!=''">
												<span class="product-item-discount">
													<xsl:text>Giảm </xsl:text>
													<xsl:value-of select="DiscountPercentage"></xsl:value-of>
													<xsl:text>%</xsl:text>
												</span>
											</xsl:when>
										</xsl:choose>
									</span>
								</xsl:if>
							</div>
							<div class="product-social absolute top-0 rem:right-[calc(100%+40px)] h-full">
								<ul class="product-social sticky rem:top-[calc(var(--header-height)+30px)] flex flex-col gap-y-5">
									<li class="product-social-item">
										<a class="flex-center w-8 h-8 rounded-full border border-primary-2 " href="#!">
											<i class="fa-brands fa-linkedin text-base text-primary-2"></i>
										</a>
									</li>
									<li class="product-social-item">
										<a class="flex-center w-8 h-8 rounded-full border border-primary-2 " href="#!">
											<i class="fa-brands fa-facebook text-base text-primary-2"></i>
										</a>
									</li>
								</ul>
							</div>
						</div>
						<h1 class="product-name title-40-full">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
							<xsl:value-of select="EditLink" disable-output-escaping="yes"/>
						</h1>
						<div class="product-price flex-between">
							<div class="price-new text-30 text-primary-2 font-bold leading-[1.3]">
								<xsl:value-of select="Price" disable-output-escaping="yes"/>
							</div>
							<xsl:if test="OldPrice != ''">
								<div class="price-old text-xl text-utility-500 line-through leading-[1.4]">
									<xsl:value-of select="OldPrice" disable-output-escaping="yes"/>
								</div>
							</xsl:if>
						</div>
						<div class="product-uses flex flex-col gap-y-5 py-5">
							<xsl:value-of select="FullContent" disable-output-escaping="yes"/>
						</div>
						<div class="product-quantity flex -lg:flex-col lg:items-center -lg:items-start -lg:gap-y-[4px] gap-x-5">
							<span class="quantity-title text-xl font-bold">Số lượng</span>
							<div class="quantity-box inline-flex overflow-hidden rounded-full border border-utility-100">
								<button class="quantity-reduce w-12 h-12 flex-center p-2.5 bg-utility-50 text-base text-utility-500 cursor-pointer select-none">
									<i class="fa-solid fa-minus"></i>
								</button>
								<input class="rem:w-[110px] -lg:rem:w-[90px] h-12 p-2.5 bg-white text-xl text-center outline-none font-bold" type="text" value="1">
									<button class="quantity-increase w-12 h-12 flex-center p-2.5 bg-utility-50 text-base text-utility-500 cursor-pointer select-none">
										<i class="fa-solid fa-plus"></i>
									</button>
								</input>
							</div>
						</div>
						<div class="product-action flex items-center gap-x-5 -lg:gap-x-[12px]">
							<a class="btn primary hover -lg:w-[65%]" href="javascript:;" onclick="AjaxCart.addproducttocart_details(this);return false;" data-productid="{ProductId}">
								<div class="block-content">
									<span>Thêm vào giỏ hàng</span>
									<i class="fa-regular fa-cart-plus"></i>
								</div>
							</a>
							<a class="btn primary !bg-primary-2 -lg:grow" href="javascript:;" onclick="AjaxCart.addproducttocart_details(this, true);return false;" data-productid="{ProductId}">
								<div class="block-content">
									<span>Mua ngay</span>
									<i class="fa-regular fa-arrow-up-right"></i>
								</div>
							</a>
						</div>
					</div>
				</div>
			</div>
		</section>
		<section class="section-descPrd section-py">
			<div class="container">
				<div class="descPrd border border-utility-100 wrap" data-toggle="tabslet">
					<ul class="descPrd-list-tab tabslet-tab flex -sm:flex-col -sm:items-stretch bg-utility-50">
						<xsl:apply-templates select="ProductAttributes" mode="Sub"></xsl:apply-templates>
					</ul>
					<xsl:apply-templates select="ProductAttributes" mode="Content"></xsl:apply-templates>
				</div>
			</div>
		</section>
		<section class="section-related-products section-py !pt-30 bg-utility-50 relative overflow-hidden">
			<div class="container">
				<div class="related flex flex-col gap-base relative z-2">
					<div class="related-top flex-between flex-wrap gap-base">
						<h2 class="related-tile title-40 text-primary-1 font-bold ">Sản phẩm liên quan</h2>
					</div>
					<div class="swiper-column-auto auto-4-column relative ">
						<div class="swiper">
							<div class="swiper-wrapper !flex-nowrap w-auto">
								<xsl:apply-templates select="ProductOther"></xsl:apply-templates>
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

	<!--TEMPLATES-->

	<xsl:template match="ProductImages">
		<div class="swiper-slide flex-[0_0_100%] !mr-0">
			<a class="img-ratio">
				<img class="lozad undefined" data-src="./img/detail-product1.svg" alt="">
					<xsl:attribute name="data-src">
						<xsl:value-of select="ImageUrl"></xsl:value-of>
					</xsl:attribute>
					<xsl:attribute name="alt">
						<xsl:value-of select="Title"></xsl:value-of>
					</xsl:attribute>
				</img>
			</a>
		</div>
	</xsl:template>

	<xsl:template match="ProductImages" mode="thumbnail">
		<div class="swiper-slide overflow-hidden cursor-pointer lg:h-[100px] border border-utility-100 select-none">
			<div class="img img-ratio ratio:pt-[1_1]">
				<img class="lozad undefined" data-src="./img/detail-product1.svg" alt="">
					<xsl:attribute name="data-src">
						<xsl:value-of select="ImageUrl"></xsl:value-of>
					</xsl:attribute>
					<xsl:attribute name="alt">
						<xsl:value-of select="Title"></xsl:value-of>
					</xsl:attribute>
				</img>
			</div>
		</div>
	</xsl:template>

	<xsl:template match="ProductOther">
		<div class="swiper-slide">
			<div class="product-item h-full w-full relative bg-white border border-transparent transition-500 group hover:border-primary-2 undefined">
				<div class="product-tag absolute left-0 top-0 flex flex-col gap-y-2.75 p-5 z-1 items-start">
					<xsl:if test="floor(ShowOption div 1) mod 2 = 1">
						<span class="update py-1.5 px-2 -md:py-1 -md:px-1.5 text-sm -md:text-[12px] text-white bg-primary-1">Mới</span>
					</xsl:if>
					<xsl:if test="OldPrice != ''">
						<span class="discount py-1.5 px-2 -md:py-1 -md:px-1.5 text-sm -md:text-[12px] text-white bg-primary-2">
							<xsl:choose>
								<xsl:when test="OldPriceDiscountPercentage!=''">
									<span class="product-item-discount">
										<xsl:text>Giảm </xsl:text>
										<xsl:value-of select="OldPriceDiscountPercentage"></xsl:value-of>
										<xsl:text>%</xsl:text>
									</span>
								</xsl:when>
								<xsl:when test="DiscountPercentage!=''">
									<span class="product-item-discount">
										<xsl:text>Giảm </xsl:text>
										<xsl:value-of select="DiscountPercentage"></xsl:value-of>
										<xsl:text>%</xsl:text>
									</span>
								</xsl:when>
							</xsl:choose>
						</span>
					</xsl:if>
				</div>
				<div class="product-thumb">
					<a class="img-ratio" href="#!">
						<img class="lozad " data-src="{ImageUrl}" alt="{Title}"/>
					</a>
				</div>
				<div class="product-info flex flex-col items-start gap-y-3 p-6 pt-5">
					<h3 class="product-name text-xl text-utility-950 font-bold line-clamp-2 leading-[1.4] transition- group-hover:text-primary-2">
						<a href="{Url}">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
							<xsl:value-of select="EditLink" disable-output-escaping="yes"/>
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
					<a class="btn primary hover" href="javascript:;" onclick="AjaxCart.addproducttocart_details(this);return false;" data-productid="{ProductId}">
						<div class="block-content">
							<span>Thêm vào giỏ hàng</span>
							<i class="fa-regular fa-cart-plus"></i>
						</div>
					</a>
				</div>
			</div>
		</div>
	</xsl:template>

	<xsl:template match="ProductAttributes" mode="Sub">
		<li class="tab-item">
			<xsl:if test ="position() = 1">
				<xsl:attribute name="class">
					<xsl:text>tab-item active</xsl:text>
				</xsl:attribute>
			</xsl:if>
			<a class="block text-xl font-bold p-5 -sm:text-center select-none cursor-pointer" href="#descPrd-tab-{position()}">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</a>
		</li>
	</xsl:template>

	<xsl:template match="ProductAttributes" mode="Content">
		<div class="descPrd-main tabslet-content active grid grid-cols-2 -lg:grid-cols-1 gap-base px-10 pt-10 pb-7.5 relative tabslet-tab" id="descPrd-tab-{position()}">
			<div class="descPrd-main-content flex flex-col gap-y-5">
				<h2 class="main-content-title text-3xl text-primary-1 font-bold">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</h2>
				<div class="format-content">
					<xsl:value-of select="Content" disable-output-escaping="yes"/>
				</div>
			</div>
			<div class="descPrd-main-img">
				<div class="img img-ratio ratio:pt-[529_640]">
					<img class="lozad undefined" data-src="./img/detail-product-desc-1.svg" alt=""/>
				</div>
			</div>
		</div>
	</xsl:template>

	<xsl:template match="Images360">
		<img>
			<xsl:attribute name="src">
				<xsl:value-of select="ImageUrl"></xsl:value-of>
			</xsl:attribute>
		</img>
	</xsl:template>


	<xsl:template match="ProductViewed">
		<div class="swiper-slide">
			<div class="product-item">
				<a class="product-img">
					<xsl:attribute name="href">
						<xsl:value-of select="Url" />
					</xsl:attribute>
					<img class="swiper-lazy" src="data:image/gif;base64,R0lGODlhAQABAAD/ACwAAAAAAQABAAACADs=">
						<xsl:attribute name="data-src">
							<xsl:value-of select="ImageUrl"></xsl:value-of>
						</xsl:attribute>
						<xsl:attribute name="alt">
							<xsl:value-of select="Title"></xsl:value-of>
						</xsl:attribute>
					</img>
					<xsl:if test="DiscountPercentage!=''">
						<div class="product-deal-coupon">
							<xsl:text>Giảm </xsl:text>
							<xsl:value-of select="DiscountPercentage"></xsl:value-of>
							<xsl:text>%</xsl:text>
						</div>
					</xsl:if>
					<xsl:if test="ShowOption>0">
						<div class="product-icon">
							<ul>
								<xsl:if test="floor(ShowOption div 1) mod 2 = 1">
									<li>
										<span class="icon-brown">new</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 2) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 1 tặng 1</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 4) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 2 tặng 2</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 8) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 3 tặng 1</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 16) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 4 tặng 1</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 32) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 5 tặng 1</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 64) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 6 tặng 1</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 128) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 3 tặng 2</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 256) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 4 tặng 2</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 512) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 5 tặng 2</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 1024) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 1 tặng 2</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 2048) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 1 tặng 3</span>
									</li>
								</xsl:if>
								<xsl:if test="floor(ShowOption div 4096) mod 2 = 1">
									<li>
										<span class="icon-blue">Mua 2 tặng 3</span>
									</li>
								</xsl:if>
								<xsl:if test="GiftDescription2!=''">
									<li class="gift-icon">
										<xsl:value-of disable-output-escaping="yes" select="GiftDescription2">
										</xsl:value-of>
									</li>
								</xsl:if>
							</ul>
						</div>
					</xsl:if>
				</a>
				<div class="product-name leading-snug">
					<a>
						<xsl:attribute name="href">
							<xsl:value-of select="Url" />
						</xsl:attribute>
						<xsl:value-of select="Title"></xsl:value-of>
					</a>
					<xsl:value-of select="EditLink" disable-output-escaping="yes"></xsl:value-of>
				</div>
				<div class="product-price flex items-end">
					<strong class="price text-main">
						<xsl:value-of disable-output-escaping="yes" select="Price"></xsl:value-of>
					</strong>
					<xsl:if test="OldPrice != ''">
						<del class="old-price">
							<xsl:value-of disable-output-escaping="yes" select="OldPrice"></xsl:value-of>
						</del>
					</xsl:if>
				</div>
				<xsl:apply-templates select="Promotion"></xsl:apply-templates>
				<xsl:if test="StockQuantity > 0">
					<a class="btn-buy background-main" style="cursor: pointer;"
						onclick="AjaxCart.addproducttocart_catalog(this);return false;">
						<xsl:attribute name="data-productid">
							<xsl:value-of select="ProductId" />
						</xsl:attribute>
						<img src="/Data/Sites/1/skins/default/img/cart-white.png" alt="Buy" />
					</a>
				</xsl:if>
				<xsl:if test="StockQuantity &lt;= 0">
					<a class="btn-buy background-dark-grey" style="cursor: pointer;">
						Liên hệ Sakuko
					</a>
				</xsl:if>
			</div>
		</div>
	</xsl:template>
</xsl:stylesheet>