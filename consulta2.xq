xquery version "3.1";

declare option output:method "html";

<html>
<head>
  <title>Informe de Valor</title>
</head>
<body>
  <h1>Objetos en estado Menta (5)</h1>

  <table border="1">
    <tr>
      <th>Nombre</th>
      <th>Fabricante</th>
      <th>Año</th>
      <th>Serial</th>
      <th>Valor (€)</th>
    </tr>

    {
      for $item in doc("retro_vault.xml")//Item
      where xs:integer($item/EstadoConservacion) = 5
      order by xs:decimal($item/ValorEstimado) descending
      
      return
        <tr>
          <td>{data($item/Nombre)}</td>
          <td>{data($item/Fabricante)}</td>
          <td>{data($item/AnioLanzamiento)}</td>
          <td>{data($item/SerialNumber)}</td>
          <td>{data($item/ValorEstimado)}</td>
        </tr>
    }

  </table>

</body>
</html>