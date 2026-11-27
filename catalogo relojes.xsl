
<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">

        <html lang="es">

            <head>
                <meta charset="UTF-8"/>
                <title>Catalogo de relojes</title>
            </head>

            <body>

                <h1>CATALOGO DE RELOJES</h1>

                <h2>HOMBRE</h2>

                <table border="1">

                    <tr>
                        <th>Modelo</th>
                        <th>Tamaño (mm)</th>
                        <th>Precio (€)</th>
                        <th>Movimiento</th>
                        <th>Pantalla</th>
                    </tr>

                    <xsl:for-each select="catalogo_relojes/hombre/reloj">

                        <tr>
                            <td><xsl:value-of select="modelo"/></td>
                            <td><xsl:value-of select="tamano_mm"/></td>
                            <td><xsl:value-of select="precio_euros"/></td>
                            <td><xsl:value-of select="movimiento"/></td>
                            <td><xsl:value-of select="pantalla"/></td>
                        </tr>

                    </xsl:for-each>

                </table>


                <h2>UNISEX</h2>

                <table border="1">

                    <tr>
                        <th>Modelo</th>
                        <th>Tamaño (mm)</th>
                        <th>Precio (€)</th>
                        <th>Movimiento</th>
                        <th>Pantalla</th>
                    </tr>

                    <xsl:for-each select="catalogo_relojes/unisex/reloj">

                        <tr>
                            <td><xsl:value-of select="modelo"/></td>
                            <td><xsl:value-of select="tamano_mm"/></td>
                            <td><xsl:value-of select="precio_euros"/></td>
                            <td><xsl:value-of select="movimiento"/></td>
                            <td><xsl:value-of select="pantalla"/></td>
                        </tr>

                    </xsl:for-each>

                </table>


                <h2>MUJER</h2>

                <table border="1">

                    <tr>
                        <th>Modelo</th>
                        <th>Tamaño (mm)</th>
                        <th>Precio (€)</th>
                        <th>Movimiento</th>
                        <th>Pantalla</th>
                    </tr>

                    <xsl:for-each select="catalogo_relojes/mujer/reloj">

                        <tr>
                            <td><xsl:value-of select="modelo"/></td>
                            <td><xsl:value-of select="tamano_mm"/></td>
                            <td><xsl:value-of select="precio_euros"/></td>
                            <td><xsl:value-of select="movimiento"/></td>
                            <td><xsl:value-of select="pantalla"/></td>
                        </tr>

                    </xsl:for-each>

                </table>

            </body>

        </html>

    </xsl:template>

</xsl:stylesheet>
