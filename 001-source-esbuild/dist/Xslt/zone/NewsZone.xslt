<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">
  <xsl:output method="html" indent="yes" />

  <xsl:template match="/ZoneList">
	  <h1 class="news-title title-40-full">Tin tức</h1>
	  <div class="menu-news">
		  <div class="swiper-column-auto featured-menu relative">
			  <div class="swiper border-b border-utility-200">
				  <ul class="swiper-wrapper featured-menu-list">
					  <xsl:apply-templates select="Zone[IsActive='true']/Zone[IsActive='true']/Zone"></xsl:apply-templates>
				  </ul>
			  </div>
			  <div class="bg-btn absolute flex justify-end top-1/2 z-3 -translate-y-1/2 right-0 w-[100px] bg-[linear-gradient(to_right,rgba(246,246,246,0.2),rgba(246,246,246,1)70%)]">
				  <button class="btn w-10 h-10 rounded-full bg-[rgba(0,0,0,0.36)] text-2xl transition-all duration-[0.4s] hover:bg-primary-2 btn-next w-7.5 h-7.5 -md:w-[25px] -md:h-[25px] !text-xs bg-primary-1">
					  <i class="fa-regular fa-angle-right text-white"></i>
				  </button>
			  </div>
		  </div>
	  </div>
  </xsl:template>

  <xsl:template match="Zone">
	  <li class="item swiper-slide featured-menu-item !w-auto !mr-0">
		  <xsl:if test="IsActive='true'">
			  <xsl:attribute name="class">
				  <xsl:text>item swiper-slide featured-menu-item !w-auto !mr-0 active</xsl:text>
			  </xsl:attribute>
		  </xsl:if>
		  <a class="py-1.75 border-b-[2px] border-transparent text-base text-utility-700 font-bold whitespace-nowrap transition-500 select-none hover:border-primary-1 hover:text-primary-1" href="">
			  <xsl:attribute name="href">
				  <xsl:value-of select="Url"></xsl:value-of>
			  </xsl:attribute>
			  <xsl:attribute name="target">
				  <xsl:value-of select="Target"></xsl:value-of>
			  </xsl:attribute>
			  <xsl:attribute name="title">
				  <xsl:value-of select="Title"></xsl:value-of>
			  </xsl:attribute>
			  <xsl:value-of select="Title"></xsl:value-of>
		  </a>
	  </li>
  </xsl:template>

</xsl:stylesheet>