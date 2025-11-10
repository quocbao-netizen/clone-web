<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ZoneList">
		<div class="listPrd-block-filter lg:col-span-3 -lg:z-[1003] -lg:fixed -lg:left-full -lg:top-0 -lg:bg-white -lg:h-full -lg:w-[60%] -lg:p-[12px] transition-500">
			<div class="block-filter lg:sticky rem:top-[calc(var(--header-height)+12px)]">
				<ul class="listPrd-filter-main wrap-item-toggle flex flex-col">
					<xsl:apply-templates select="Zone[IsActive='true']/Zone[IsActive='true']/Zone"></xsl:apply-templates>
					<div class="btn-listPrd-filter lg:hidden absolute right-full top-1/2 -translate-y-1/2 flex-center w-[35px] h-[35px] rounded-[4px] bg-primary-1 transition-500 cursor-pointer select-none">
						<i class="fa-solid fa-filter text-[16px] text-white"></i>
						<i class="fa-solid fa-xmark text-[16px] text-white hidden"></i>
					</div>
				</ul>
			</div>
		</div>
	</xsl:template>

	<xsl:template match="Zone">
		<li class="listPrd-filter-item item-toggle cursor-pointer">
			<div class="flex-between title">
				<div class="name">
					<a href="{Url}">
						<xsl:value-of select="Title"></xsl:value-of>
					</a>
				</div>
			</div>
			<xsl:if test="count(Zone) > 0">
				<div class="hidden block-mega-menu">
					<ul class="mega-menu p-5 flex flex-col gap-y-4 bg-utility-50 mt-4">
						<xsl:apply-templates select="Zone" mode="Child"></xsl:apply-templates>
					</ul>
				</div>
			</xsl:if>
		</li>
	</xsl:template>

	<xsl:template match="Zone" mode="Child">
		<li class="mega-menu-item text-xl text-utility-950 leading-[1.4] ">
			<a href="{Url}">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</a>
		</li>
	</xsl:template>

</xsl:stylesheet>