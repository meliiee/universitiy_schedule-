--Nje xml path query ,i cili merr te gjitha te dhenat nga tabela.
	
SELECT
    Dega,
    Viti,
    Paraleli,
    Lenda,
    Tipi,
    Pedagog,
    Dita,
    Klasa,
    Ora
FROM OrariUniversitetit
FOR XML PATH('Orar'), ROOT('OrariUniversitetit');



--Nje xml ku cdo paralel ka brenda listen e lendeve.

SELECT Viti AS "Viti",
       Paraleli AS "Paraleli",
       (
         SELECT Lenda AS "Emri",
                Tipi AS "Tipi",
                Dita, Klasa, Ora
         FROM OrariUniversitetit AS O2
         WHERE O2.Viti = O1.Viti AND O2.Paraleli = O1.Paraleli
         FOR XML PATH('Lende'), TYPE
       )
FROM OrariUniversitetit AS O1
GROUP BY Viti, Paraleli
FOR XML RAW('Paralel'), ROOT('OrariUniversitetit');

--Nje xml qe grupon oraret sipas dites se javes.

SELECT Dita AS "@Emri",
       (
         SELECT Lenda, Tipi, Klasa, Ora
         FROM OrariUniversitetit AS O2
         WHERE O2.Dita = O1.Dita
         FOR XML PATH('Lende'), TYPE
       )
FROM OrariUniversitetit AS O1
GROUP BY Dita
FOR XML PATH('Dita'), ROOT('OrariUniversitetit');


--Nje xml query qe perdor EXPLICIT per te ndertuar XML me kontroll te plote.

SELECT 1 AS Tag,
       NULL AS Parent,
       Dega AS [Orar!1!Dega],
       Viti AS [Orar!1!Viti],
       Paraleli AS [Orar!1!Paraleli],
       Lenda AS [Orar!1!Lenda],
       Tipi AS [Orar!1!Tipi],
       Pedagog AS [Orar!1!Pedagog],
       Dita AS [Orar!1!Dita],
       Klasa AS [Orar!1!Klasa],
       Ora AS [Orar!1!Ora]
FROM OrariUniversitetit
FOR XML EXPLICIT, ROOT('OrariUniversitetit');


-- Ky query perdor AUTO me nje subquery per te ndare lendet sipas vitit.
SELECT Viti,
       (SELECT Paraleli, Lenda, Tipi, Dita, Klasa, Ora
        FROM OrariUniversitetit O2
        WHERE O2.Viti = O1.Viti
        FOR XML AUTO, ELEMENTS, TYPE)
FROM OrariUniversitetit O1
GROUP BY Viti
FOR XML AUTO, ROOT('OrariUniversitetit');