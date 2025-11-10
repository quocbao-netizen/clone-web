<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />

	<xsl:template match="/ProductFilter">
		<div class="listPrd-top flex-between flex-wrap gap-base">
			<h2 class="listPrd-title title-40-full">
				<xsl:value-of disable-output-escaping="yes" select="ModuleTitle"></xsl:value-of>
			</h2>
			<div class="listPrd-arrange flex items-center gap-x-5">
				<span class="text-lg text-utility-950 font-semibold">Sắp xếp</span>
				<div class="product-filter-container ajaxfilterresponse">
					<select class="text-lg py-2.5 px-3 bg-utility-50 text-utility-500 outline-none cursor-pointer rem:w-[138px] ajaxsort">
						<option value="{ClearAllUrl}">Tất cả</option>
						<xsl:apply-templates select="SortBy" />
					</select>
				</div>
			</div>
		</div>
	</xsl:template>

	<xsl:template match="SortBy">
		<option value="{Url}">
			<xsl:if test="IsActive='true'">
				<xsl:attribute name="class">
					<xsl:text>active</xsl:text>
				</xsl:attribute>
			</xsl:if>
			<xsl:value-of select="Title"/>
		</option>
	</xsl:template>
</xsl:stylesheet>