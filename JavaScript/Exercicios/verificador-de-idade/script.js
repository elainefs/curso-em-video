function verificar() {
  var data = new Date();
  var ano = data.getFullYear();
  var fano = document.getElementById("txtano");
  var res = document.querySelector("div#res");

  if (fano.value.length == 0 || Number(fano.value) > ano) {
    window.alert("[ERRO] Verifique os dados e tente novamente!");
  } else {
    var fsex = document.getElementsByName("radsex");
    var idade = ano - Number(fano.value);
    var genero = "";
    var img = document.createElement("img");
    img.setAttribute("id", "foto");
    if (fsex[0].checked) {
      genero = "Homem";
      if (idade >= 0 && idade < 10) {
        img.setAttribute("src", "./src/crianca-h.jpg");
      } else if (idade < 21) {
        img.setAttribute("src", "./src/jovem-h.jpg");
      } else if (idade < 50) {
        img.setAttribute("src", "./src/adulto-h.jpg");
      } else {
        img.setAttribute("src", "./src/idoso-h.jpg");
      }
    } else if (fsex[1].checked) {
      genero = 'Mulher'
      if (idade >= 0 && idade < 10) {
        img.setAttribute("src", "./src/crianca-m.jpg");
      } else if (idade < 21) {
        img.setAttribute("src", "./src/jovem-m.jpg");
      } else if (idade < 50) {
        img.setAttribute("src", "./src/adulto-m.jpg");
      } else {
        img.setAttribute("src", "./src/idosa-m.jpg");
      }
    }
    res.style.textAlign = 'center' 
    res.innerHTML = `Detectamos ${genero} com ${idade} anos`
    res.appendChild(img)
  }
}
