xquery version "3.1";

declare option output:method "html";

<html>
<head>
  <title>Catálogo Hardware (Antes de 1985)</title>
</head>
<body>
  <h1>Catálogo - Era Dorada</h1>

  {
    for $item in doc("retro_vault.xml")//Item
    where $item/categoria = "Hardware"
      and xs:integer($item/AnioLanzamiento) < 1985
    order by xs:integer($item/AnioLanzamiento)
    
    return
      <article>
        <h2>{data($item/Nombre)}</h2>
        <p><strong>Fabricante:</strong> {data($item/Fabricante)}</p>
        <p><strong>Año:</strong> {data($item/AnioLanzamiento)}</p>
        <p><strong>Serial:</strong> {data($item/SerialNumber)}</p>
      </article>
  }

</body>
</html>