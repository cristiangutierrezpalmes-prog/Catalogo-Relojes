<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">

        <html lang="es">

            <head>
                <meta charset="UTF-8"/>
                <title>Catalogo de relojes</title>

                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; color: #333; }
                    h1 { text-align: center; }

                    /* Cada bloque (título + tabla) es una caja de color */
                    .bloque { padding: 10px 20px 20px; margin-bottom: 30px; border-radius: 10px; border: 2px solid; }

                    table { border-collapse: collapse; width: 100%; background: white; }
                    th, td { padding: 6px 10px; text-align: center; border: 1px solid #ccc; }
                    td img { width: 80px; height: 80px; object-fit: contain; }

                    /* HOMBRE: azul suave */
                    .hombre { background: #e3eefa; border-color: #9dbde3; }
                    .hombre th { background: #b9d3f0; }

                    /* UNISEX: violeta suave */
                    .unisex { background: #eee4f7; border-color: #bba3dc; }
                    .unisex th { background: #d4c2ec; }

                    /* MUJER: rojo suave */
                    .mujer { background: #fbe4e4; border-color: #e5a5a5; }
                    .mujer th { background: #f2bcbc; }
                </style>
            </head>

            <body>

                <h1>CATALOGO DE RELOJES</h1>

                <!-- ===================== HOMBRE ===================== -->
                <div class="bloque hombre">

                    <h2>HOMBRE</h2>

                    <table>

                        <tr>
                            <th>Foto</th>
                            <th>Modelo</th>
                            <th>Tamaño (mm)</th>
                            <th>Precio (€)</th>
                            <th>Movimiento</th>
                            <th>Pantalla</th>
                        </tr>

                        <xsl:for-each select="catalogo_relojes/hombre/reloj">

                            <tr>
                                <td><img src="{imagen}" alt="{modelo}"/></td>
                                <td><xsl:value-of select="modelo"/></td>
                                <td><xsl:value-of select="tamano_mm"/></td>
                                <td><xsl:value-of select="precio_euros"/></td>
                                <td><xsl:value-of select="movimiento"/></td>
                                <td><xsl:value-of select="pantalla"/></td>
                            </tr>

                        </xsl:for-each>

                    </table>

                </div>


                <!-- ===================== UNISEX ===================== -->
                <div class="bloque unisex">

                    <h2>UNISEX</h2>

                    <table>

                        <tr>
                            <th>Foto</th>
                            <th>Modelo</th>
                            <th>Tamaño (mm)</th>
                            <th>Precio (€)</th>
                            <th>Movimiento</th>
                            <th>Pantalla</th>
                        </tr>

                        <xsl:for-each select="catalogo_relojes/unisex/reloj">

                            <tr>
                                <td><img src="{imagen}" alt="{modelo}"/></td>
                                <td><xsl:value-of select="modelo"/></td>
                                <td><xsl:value-of select="tamano_mm"/></td>
                                <td><xsl:value-of select="precio_euros"/></td>
                                <td><xsl:value-of select="movimiento"/></td>
                                <td><xsl:value-of select="pantalla"/></td>
                            </tr>

                        </xsl:for-each>

                    </table>

                </div>


                <!-- ===================== MUJER ===================== -->
                <div class="bloque mujer">

                    <h2>MUJER</h2>

                    <table>

                        <tr>
                            <th>Foto</th>
                            <th>Modelo</th>
                            <th>Tamaño (mm)</th>
                            <th>Precio (€)</th>
                            <th>Movimiento</th>
                            <th>Pantalla</th>
                        </tr>

                        <xsl:for-each select="catalogo_relojes/mujer/reloj">

                            <tr>
                                <td><img src="{imagen}" alt="{modelo}"/></td>
                                <td><xsl:value-of select="modelo"/></td>
                                <td><xsl:value-of select="tamano_mm"/></td>
                                <td><xsl:value-of select="precio_euros"/></td>
                                <td><xsl:value-of select="movimiento"/></td>
                                <td><xsl:value-of select="pantalla"/></td>
                            </tr>

                        </xsl:for-each>

                    </table>

                </div>

            </body>

        </html>

    </xsl:template>

</xsl:stylesheet>
