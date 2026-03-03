function ngarkoVitet() {
  const dega = document.getElementById("dega").value;
  const xhr = new XMLHttpRequest();
  xhr.open("GET", "orari.xml", true);
  xhr.onload = function() {
    if (xhr.status === 200) {
      const xml = xhr.responseXML;
      const vitet = new Set();
      const rows = xml.getElementsByTagName("row");
      for (let r of rows) {
        if (r.getAttribute("Dega") === dega) {
          vitet.add(r.getAttribute("Viti"));
        }
      }
      const vitiDropdown = document.getElementById("viti");
      vitiDropdown.innerHTML = "<option value=''>--zgjidh vitin--</option>";
      vitet.forEach(v => {
        vitiDropdown.innerHTML += `<option value="${v}">Viti ${v}</option>`;
      });
    }
  };
  xhr.send();
}


function ngarkoParalelin() {
  const dega = document.getElementById("dega").value;
  const viti = document.getElementById("viti").value;
  const xhr = new XMLHttpRequest();
  xhr.open("GET", "orari.xml", true);
  xhr.onload = function() {
    if (xhr.status === 200) {
      const xml = xhr.responseXML;
      const paralel = new Set();
      const rows = xml.getElementsByTagName("row");
      for (let r of rows) {
        if (r.getAttribute("Dega") === dega &&
            r.getAttribute("Viti") === viti) {
          paralel.add(r.getAttribute("Paraleli"));
        }
      }
      const paraleliDropdown = document.getElementById("paraleli");
      paraleliDropdown.innerHTML = "<option value=''>--zgjidh paralelin--</option>";
      paralel.forEach(p => {
        paraleliDropdown.innerHTML += `<option value="${p}">Paraleli ${p}</option>`;
      });
    }
  };
  xhr.send();
}

// Afishon rezultatet sipas zgjedhjes
function afisho() {
  const dega = document.getElementById("dega").value;
  const viti = document.getElementById("viti").value;
  const paraleli = document.getElementById("paraleli").value;

  if (!dega || !viti || !paraleli) {
    document.getElementById("rezultati").innerText = "Ju lutem plotësoni zgjedhjet.";
    return;
  }

  const xhrXML = new XMLHttpRequest();
  const xhrXSL = new XMLHttpRequest();

  xhrXML.open("GET", "orari.xml", true);
  xhrXSL.open("GET", "orari.xsl", true);

  xhrXML.onload = function() {
    if (xhrXML.status === 200) {
      const xml = xhrXML.responseXML;

      xhrXSL.onload = function() {
        if (xhrXSL.status === 200) {
          const xsl = xhrXSL.responseXML;
          const xsltProcessor = new XSLTProcessor();
          xsltProcessor.importStylesheet(xsl);

          xsltProcessor.setParameter(null, "degaZgjedhur", dega);
          xsltProcessor.setParameter(null, "vitiZgjedhur", viti);
          xsltProcessor.setParameter(null, "paraleliZgjedhur", paraleli);

          const resultDocument = xsltProcessor.transformToFragment(xml, document);
          const container = document.getElementById("rezultati");
          container.innerHTML = "";
          container.appendChild(resultDocument);
        }
      };
      xhrXSL.send();
    }
  };
  xhrXML.send();
}