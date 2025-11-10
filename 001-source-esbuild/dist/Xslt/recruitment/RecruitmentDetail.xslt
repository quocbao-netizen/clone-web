<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
	<xsl:output method="html" indent="yes" />
	<xsl:template match="/RecruitmentDetail">
		<section class="section-detailRecruit section-py">
			<div class="container">
				<div class="detailRecruit">
					<h1 class="detailRecruit-title title-40-full">
						<xsl:value-of select="Title" disable-output-escaping="yes"/>	
					</h1>
					<div class="detailRecruit-block grid grid-cols-2 -lg:grid-cols-1 gap-base mt-10">
						<div class="detailRecruit-imgBanner">
							<div class="img-ratio ratio:pt-[472_680]">
								<img class="lozad undefined" data-src="{Images[1]/ImageUrl}" alt="{Title}"/>
							</div>
						</div>
						<div class="detailRecruit-meta flex flex-col gap-y-6">
							<xsl:value-of select="FullContent" disable-output-escaping="yes"/>
						</div>
					</div>
				</div>
			</div>
		</section>
		<section class="section-jobDesc section-py">
			<div class="container">
				<div class="jobDesc grid grid-cols-12 gap-base">
					<ul class="list-jobDesc col-span-9 -lg:col-span-full -lg:order-2 flex flex-col gap-y-10">
						<xsl:apply-templates select="Attributes"></xsl:apply-templates>
					</ul>
					<div class="jobDesc-action col-span-3 -lg:col-span-full -lg:order-1">
						<div class="sticky top-[var(--header-height)]">
							<div class="action-btn bg-neutral-50 p-6">
								<a class="btn primary" href="{ApplyUrl}">
									<div class="block-content">
										<span>Ứng tuyển</span>
										<i class="fa-regular fa-arrow-up-right"></i>
									</div>
								</a>
								<a class="btn primary mt-3" href="{FileUrl}">
									<div class="block-content">
										<span>Tải hồ sơ ứng tuyển</span>
										<i class="fa-regular fa-file-arrow-down"></i>
									</div>
								</a>
							</div>
							<div class="recruit-pos mt-10">
								<span class="recruit-pos-title block py-5 px-6 bg-primary-1 text-2xl text-white font-bold">Vị trí tuyển dụng khác</span>
								<ul class="recruit-pos-list">
									<xsl:apply-templates select="RecruitmentOther"></xsl:apply-templates>
								</ul>
							</div>
						</div>
					</div>
				</div>
			</div>
		</section>
	</xsl:template>
	<xsl:template match="Attributes">
		<li class="jobDesc-item bg-utility-50 p-10">
			<span class="jobDesc-title text-2xl text-primary-1 font-bold">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</span>
			<div class="jobDesc-main-content flex flex-col gap-y-2 mt-6 text-xl leading-[1.4] list-disc pl-6.5">
				<xsl:value-of select="Content" disable-output-escaping="yes"/>
			</div>
		</li>
	</xsl:template>
	<xsl:template match="RecruitmentOther">
		<li class="recruit-pos-item p-6 border-b border-utility-200 last:border-none">
			<span class="profile-title text-xl font-bold leading-[1.4]">
				<xsl:value-of select="Title" disable-output-escaping="yes"/>
			</span>
			<div class="profile-deadline mt-4.5 flex items-center gap-x-2.5">
				<svg class="w-4.5 h-5 fill-primary-1" viewBox="0 0 16 18" fill="none" xmlns="http://www.w3.org/2000/svg">
					<path d="M9 10.2305L10.8633 10.5117C11.1797 10.5469 11.2852 10.9336 11.0742 11.1445L9.73828 12.4453L10.0547 14.2734C10.0898 14.5898 9.77344 14.8008 9.52734 14.6602L7.875 13.7812L6.1875 14.6602C5.94141 14.8008 5.625 14.5898 5.66016 14.2734L5.97656 12.4453L4.64062 11.1445C4.42969 10.9336 4.53516 10.5469 4.85156 10.5117L6.71484 10.2305L7.52344 8.54297C7.66406 8.29688 8.05078 8.29688 8.19141 8.54297L9 10.2305ZM4.5 0C4.95703 0 5.34375 0.386719 5.34375 0.84375V2.25H10.4062V0.84375C10.4062 0.386719 10.7578 0 11.25 0C11.707 0 12.0938 0.386719 12.0938 0.84375V2.25H13.5C14.7305 2.25 15.75 3.26953 15.75 4.5V15.75C15.75 17.0156 14.7305 18 13.5 18H2.25C0.984375 18 0 17.0156 0 15.75V4.5C0 3.26953 0.984375 2.25 2.25 2.25H3.65625V0.84375C3.65625 0.386719 4.00781 0 4.5 0ZM14.0625 6.75H1.6875V15.75C1.6875 16.0664 1.93359 16.3125 2.25 16.3125H13.5C13.7812 16.3125 14.0625 16.0664 14.0625 15.75V6.75Z" fill="#006839"></path>
				</svg>
				<span class="text-lg text-primary-1">Hạn nộp hồ sơ</span>
				<span class="profile-date text-lg">
					<xsl:value-of select="EndDate" disable-output-escaping="yes"/>
				</span>
			</div>
		</li>
	</xsl:template>
</xsl:stylesheet>
