let numero = document.querySelector("input#numeroFormulario");
let lista = document.querySelector("select#lista");
let resultado = document.querySelector("div#resultado");
let valores = [];

function isNumero(n) {
  if (Number(n) >= 1 && Number(n) <= 100) {
    return true;
  } else {
    return false;
  }
}

function inLista(n, l) {
  if (l.indexOf(Number(n)) != -1) {
    return true;
  } else {
    return false;
  }
}

function adicionar() {
  if (isNumero(numero.value) && !inLista(numero.value, valores)) {
    valores.push(Number(numero.value)); // usa o .value para pegar de fato o valor inserido em numero

    let item = document.createElement("option");
    item.text = `Valor ${numero.value} adicionado`; // o item é um option do select que vai receber em formato de texto (.text) o template string

    lista.appendChild(item); // o appenChild coloca um filho dentro de lista, que o select, que nesse caso vai ser um option

    resultado.innerHTML = "";
  } else {
    alert("Valor inválido ou já está na lista");
  }
  // essas duas linhas abaixo servem para limpar e dar foco dentro do input após realizar a inserção do item na lista
  numero.value = "";
  numero.focus();
}

function finalizar() {
  if (valores.length == 0) {
    alert("Adicione valores antes de finalizar!");
  } else {
    let total = valores.length;

    let maior = valores[0];
    let menor = valores[0];
    let soma = 0;
    let media = 0;

    for (let posicao in valores) {
      soma += valores[posicao]
      if (valores[posicao] > maior) {
        maior = valores[posicao];
      }
      if (valores[posicao] < menor) {
        menor = valores[posicao];
      }
    }

    media = soma/total

    resultado.innerHTML = "";
    resultado.innerHTML += `<p>Ao todo, temos ${total} números cadastrados</p>`;
    resultado.innerHTML += `<p>O maior número adicionado foi ${maior}</p>`;
    resultado.innerHTML += `<p>O menor número adicionado foi ${menor}</p>`;
    resultado.innerHTML += `<p>A soma dos valores adicionados é ${soma}</p>`;
    resultado.innerHTML += `<p>A média dos valores adicionados é ${media}</p>`;
  }
}
