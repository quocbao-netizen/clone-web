<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />
	<xsl:template name="ProductItem">
		<div class="product-item h-full w-full relative bg-white border border-transparent transition-500 group hover:border-primary-2 border-utility-100">
			<div class="product-tag absolute left-0 top-0 flex flex-col gap-y-2.75 p-5 z-1 items-start">
				<xsl:if test="floor(ShowOption div 1) mod 2 = 1">
					<div class="update py-1.5 px-2 -md:py-1 -md:px-1.5 text-sm -md:text-[12px] text-white bg-primary-1">
						Mới
					</div>
				</xsl:if>
				<xsl:if test="OldPrice != ''">
					<div class="discount py-1.5 px-2 -md:py-1 -md:px-1.5 text-sm -md:text-[12px] text-white bg-primary-2">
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
					</div>
				</xsl:if>
			</div>
			<div class="product-thumb">
				<a class="img-ratio" href="#!">
					<xsl:attribute name="href">
						<xsl:value-of select="Url"></xsl:value-of>
					</xsl:attribute>
					<xsl:attribute name="target">
						<xsl:value-of select="Target"></xsl:value-of>
					</xsl:attribute>
					<img class="lozad " data-src="./img/product/product-1.svg" alt="">
						<xsl:attribute name="data-src">
							<xsl:value-of select="ImageUrl"></xsl:value-of>
						</xsl:attribute>
						<xsl:attribute name="alt">
							<xsl:value-of select="Title"></xsl:value-of>
						</xsl:attribute>
					</img>
				</a>
			</div>
			<div class="product-info flex flex-col items-start gap-y-3 p-6 pt-5">
				<h3 class="product-name text-xl text-utility-950 font-bold line-clamp-2 leading-[1.4] transition- group-hover:text-primary-2">
					<a href="#!">
						<xsl:attribute name="href">
							<xsl:value-of select="Url"></xsl:value-of>
						</xsl:attribute>
						<xsl:attribute name="target">
							<xsl:value-of select="Target"></xsl:value-of>
						</xsl:attribute>
						<xsl:value-of select="Title"></xsl:value-of>
						<xsl:value-of select="EditLink" disable-output-escaping="yes"></xsl:value-of>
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
				<div class="block-btn flex-1 items-end">
					<a class="btn primary hover" href="#" onclick="AjaxCart.addproducttocart_catalog(this);return false;" data-productid="{ProductId}">
						<div class="block-content">
							<span>Thêm vào giỏ háng</span>
							<i class="fa-regular fa-cart-plus"></i>
						</div>
					</a>
				</div>
			</div>
		</div>
	</xsl:template>

</xsl:stylesheet>