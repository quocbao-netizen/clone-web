<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />
	<xsl:template match="/RecruitmentList">
		<section class="section-work-jobs section-py">
			<div class="container">
				<div class="work-jobs flex flex-col gap-y-10 items-center">
					<div class="work-jobs-content flex flex-col items-center gap-y-3">
						<div class="title title-40-full">
							<xsl:value-of select="Title" disable-output-escaping="yes"/>
						</div>
						<div class="content text-base">
							<xsl:value-of select="Description" disable-output-escaping="yes"/>
						</div>
					</div>
					<div class="overflow-x-auto w-full">
						<table class="work-jobs-tb w-full -lg:w-[1000px]">
							<tr class="tb-row-title">
								<th class="w-[calc(81/1400*100%)] px-5 py-2.25 bg-primary-1 text-xl text-white uppercase border border-utility-100">STT</th>
								<th class="w-[calc(595/1400*100%)] px-5 py-2.25 bg-primary-1 text-xl text-white text-left uppercase border border-utility-100">VỊ TRÍ TUYỂN DỤNG</th>
								<th class="w-[calc(240/1400*100%)] px-5 py-2.25 bg-primary-1 text-xl text-white uppercase border border-utility-100">KHU VỰC</th>
								<th class="w-[calc(240/1400*100%)] px-5 py-2.25 bg-primary-1 text-xl text-white uppercase border border-utility-100">HẠN NỘP HỒ SƠ</th>
								<th class="w-[calc(244/1400*100%)] px-5 py-2.25 bg-primary-1 text-xl text-white uppercase border border-utility-100"> </th>
							</tr>
							<xsl:apply-templates select="Recruitment"></xsl:apply-templates>

						</table>
					</div>
					<xsl:if test="NextPageUrl != ''">
						<a class="btn primary" href="">
							<div class="block-content">
								<span>Xem thêm</span>
								<i class="fa-regular fa-chevron-down"></i>
							</div>
						</a>
					</xsl:if>
				</div>
			</div>
		</section>
	</xsl:template>

	<xsl:template match="Recruitment">
		<tr class="tb-row text-xl text-center leading-[1.4]">
			<td class="font-bold px-5 py-3 border border-utility-100">
				<xsl:value-of select="position()"/>
			</td>
			<td class="text-left px-5 py-3 border border-utility-100">
				<a href="{Url}">
					<xsl:value-of select="Title" disable-output-escaping="yes"/>
				</a>
			</td>
			<td class="px-5 py-3 border border-utility-100">
				<xsl:value-of select="Province" disable-output-escaping="yes"/>
			</td>
			<td class="px-5 py-3 border border-utility-100">
				<xsl:value-of select="CreatedDate" disable-output-escaping="yes"/>
			</td>
			<td class="px-5 py-3 border border-utility-100 flex-center">
				<a href="{FileUrl}" class="work-jobs-tb-downloadDocument text-primary-1 flex items-center gap-x-3 text-xl select-none cursor-pointer">
					<i class="fa-regular fa-folder-arrow-down"></i>
					<span>Tải tài liệu</span>
				</a>
			</td>
		</tr>
	</xsl:template>
</xsl:stylesheet>
