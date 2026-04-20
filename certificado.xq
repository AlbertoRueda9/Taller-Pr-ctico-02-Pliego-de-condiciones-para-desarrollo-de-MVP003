xquery version "3.1";

declare option output:method "html";

declare variable $serial external;

let $item := doc("retro_vault.xml")//Item[SerialNumber = $serial]

return
<html>
<head>
  <title>Certificado de Autenticidad</title>
</head>
<body>

  <h1>Certificado de Autenticidad</h1>

  {
    if (exists($item)) then
      <article>
        <h2>{data($item/Nombre)}</h2>
        <p><strong>Fabricante:</strong> {data($item/Fabricante)}</p>
        <p><strong>Categoría:</strong> {data($item/categoria)}</p>
        <p><strong>Año:</strong> {data($item/AnioLanzamiento)}</p>
        <p><strong>Estado:</strong> {data($item/EstadoConservacion)}</p>
        <p><strong>Valor:</strong> {data($item/ValorEstimado)} €</p>
        <p><strong>Serial:</strong> {data($item/SerialNumber)}</p>
      </article>
    else
      <p>No se encontró ningún ítem con ese número de serie.</p>
  }

</body>
</html>