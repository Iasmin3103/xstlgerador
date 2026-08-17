// Chaveiro premium com cores personalizadas
nome = "__NOME_MVP__";
fonte_geral = "__FONTE_GERAL__";
cor_primaria = "__COR_PRIMARIA__";
cor_secundaria = "__COR_SECUNDARIA__";
cor_texto = "__COR_TEXTO__";

// Estilo/moldura (novo)
moldura_tipo = "__MOLDURA_TIPO__"; // nenhuma | simples | dupla | ornamentada
moldura_ativa = __MOLDURA_ATIVA__;
moldura_largura = __MOLDURA_LARGURA__;
canto_raio = __CANTO_RAIO__;
bisel = __BISEL__;

esp = 3;
alt_nome = 1.8;
altura_letras = alt_nome;
esp_base = esp;
altura_total = esp_base + altura_letras;
largura_min = 32;
altura_placa = 14;
furo_d = 3.6;
margem_furo = 6;

// Largura da placa estimada pelo tamanho do texto (MVP).
l_placa = max(largura_min, len(nome) * 5.8 + 22);

module roundrect_2d(w, h, r) {
  offset(r)
    square([max(0.01, w - 2 * r), max(0.01, h - 2 * r)], center = true);
}

module placa_base_2d() {
  // cantos mais suaves = aparência premium + melhor toque
  roundrect_2d(l_placa, altura_placa, min(canto_raio, min(l_placa, altura_placa) / 2 - 0.2));
}

module placa_base() {
  // base com bisel leve (sem overhang)
  linear_extrude(height = max(0.1, esp_base - bisel))
    placa_base_2d();
  if (bisel > 0) {
    translate([0, 0, esp_base - bisel])
      linear_extrude(height = bisel)
        offset(delta = -bisel)
          placa_base_2d();
  }
}

module texto_extrudido() {

  // margem interna da placa
  margem = 4;

  // largura útil
  largura_util = l_placa - margem;

  // cálculo mais preciso baseado em caracteres
  tamanho = min(
    altura_placa * 0.65, 
    largura_util / (len(nome) * 0.55)
  );

  translate([0, 0, esp_base])
    linear_extrude(altura_letras)
      offset(delta = 0.25) // deixa mais "gordinho" (premium)
        text(
          nome,
          size = tamanho,
          font = fonte_geral,
          halign = "center",
          valign = "center",
          spacing = 1.05
        );
}


module moldura_2d() {
  if (!moldura_ativa || moldura_tipo == "nenhuma") children();
  w = l_placa;
  h = altura_placa;
  r = min(canto_raio, min(w, h) / 2 - 0.2);
  if (moldura_tipo == "simples") {
    difference() {
      roundrect_2d(w, h, r);
      offset(delta = -moldura_largura) roundrect_2d(w, h, r);
    }
  } else if (moldura_tipo == "dupla") {
    difference() {
      roundrect_2d(w, h, r);
      offset(delta = -moldura_largura) roundrect_2d(w, h, r);
    }
    difference() {
      offset(delta = -(moldura_largura + 1.2)) roundrect_2d(w, h, r);
      offset(delta = -(moldura_largura + 2.0)) roundrect_2d(w, h, r);
    }
  } else { // ornamentada
    difference() {
      roundrect_2d(w, h, r);
      offset(delta = -(moldura_largura * 0.9)) roundrect_2d(w, h, r);
    }
    for (x = [-w/2 + 6 : 6 : w/2 - 6]) {
      translate([x, h/2 - 1.2]) circle(d = 1.1, $fn = 24);
      translate([x, -h/2 + 1.2]) circle(d = 1.1, $fn = 24);
    }
  }
}

difference() {
  union() {
    placa_base();
    texto_extrudido();
    // moldura em baixo relevo para destacar contorno
    if (moldura_ativa && moldura_tipo != "nenhuma")
      translate([0, 0, esp_base - 0.55])
        linear_extrude(0.55)
          moldura_2d();
  }
  translate([l_placa / 2 - margem_furo, 0, -0.05])
    cylinder(d = furo_d, h = altura_total + 0.2, $fn = 48);
}
