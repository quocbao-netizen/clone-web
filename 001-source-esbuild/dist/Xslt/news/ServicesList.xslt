<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
  <xsl:output method="html" indent="yes" />

  <xsl:template match="/NewsList">
	  <h1 class="hidden">
		  <xsl:value-of select="Title" disable-output-escaping="yes"/>
	  </h1>
	  <section class="section-service section-py">
		  <div class="container">
			  <ul class="list-service grid grid-cols-1 md:grid-cols-2 lg:grid-cols-1 gap-y-5 -lg:gap-base">
				  <xsl:apply-templates select="News"></xsl:apply-templates>
			  </ul>
		  </div>
	  </section>
  </xsl:template>

  <xsl:template match="News">
	  <li class="service-item grid grid-cols-2 -lg:grid-cols-1 ">
		  <div class="service-item-img img-full">
			  <div class="img-ratio ratio:pt-[364_700]">
				  <img class="lozad undefined" data-src="{ImageUrl}" alt="{Title}"/>
			  </div>
		  </div>
		  <div class="service-item-content lg:flex-center px-16 py-10 -lg:px-[20px] -xl:py-[20px] bg-utility-50">
			  <div class="flex flex-col gap-y-5 items-start">
				  <h2 class="title title-40-full">
					  <xsl:value-of select="Title" disable-output-escaping="yes"/>
				  </h2>
				  <p class="content text-xl leading-[1.4]">
					  <xsl:value-of select="BriefContent" disable-output-escaping="yes"/>
				  </p>
				  <a class="btn primary hover" href="{Url}">
					  <div class="block-content">
						  <span>Xem thêm</span>
						  <i class="fa-regular fa-arrow-up-right"></i>
					  </div>
				  </a>
				  <xsl:value-of select="EditLink" disable-output-escaping="yes"></xsl:value-of>
			  </div>
		  </div>
	  </li>
  </xsl:template>

</xsl:stylesheet>