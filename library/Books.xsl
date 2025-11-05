<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:template match="/">
    <html>
      <head>
        <title>Library Book Collection</title>
        <style>
          body { font-family: Arial; background-color: #eef; margin: 20px; }
          h1 { color: #0055aa; text-align: center; }
          .book { background: #fff; border: 1px solid #aaa; padding: 10px; margin: 10px auto; width: 70%; }
          .label { font-weight: bold; }
        </style>
      </head>
      <body>
        <h1>Library Book Collection</h1>
        <xsl:for-each select="library/book">
          <div class="book">
            <h2><xsl:value-of select="title"/></h2>
            <p><span class="label">Author:</span> <xsl:value-of select="authors/author/firstname"/> <xsl:value-of select="authors/author/lastname"/></p>
            <p><span class="label">Subject:</span> <xsl:value-of select="subject"/></p>
            <p><span class="label">ISBN:</span> <xsl:value-of select="isbn"/></p>
            <p><span class="label">Publisher:</span> <xsl:value-of select="publisher"/></p>
            <p><span class="label">Publication Date:</span> <xsl:value-of select="pubdate"/></p>
            <p><span class="label">Language:</span> <xsl:value-of select="language"/></p>
            <p><span class="label">Summary:</span> <xsl:value-of select="summary"/></p>
          </div>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
