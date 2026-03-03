<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:param name="degaZgjedhur"/>
  <xsl:param name="vitiZgjedhur"/>
  <xsl:param name="paraleliZgjedhur"/>

  <xsl:template match="/">
    <html>
      <body>
        <h2>Orari i filtruar</h2>
        <table border="1">
          <tr>
            <th>Dega</th>
            <th>Viti</th>
            <th>Paraleli</th>
            <th>Lënda</th>
            <th>Tipi</th>
            <th>Pedagog</th>
            <th>Dita</th>
            <th>Klasa</th>
            <th>Ora</th>
          </tr>
          <xsl:for-each select="OrariUniversitetit/row[
            @Dega=$degaZgjedhur and
            @Viti=$vitiZgjedhur and
            @Paraleli=$paraleliZgjedhur
          ]">
            <tr>
              <td><xsl:value-of select="@Dega"/></td>
              <td><xsl:value-of select="@Viti"/></td>
              <td><xsl:value-of select="@Paraleli"/></td>
              <td><xsl:value-of select="@Lenda"/></td>
              <td><xsl:value-of select="@Tipi"/></td>
              <td><xsl:value-of select="@Pedagog"/></td>
              <td><xsl:value-of select="@Dita"/></td>
              <td><xsl:value-of select="@Klasa"/></td>
              <td><xsl:value-of select="@Ora"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>