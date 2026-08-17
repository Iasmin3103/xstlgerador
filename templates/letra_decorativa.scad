// Letra decorativa com base de nome e estrutura para ficar em pe
letra = "__LETRA__";
nome = "__NOME_MVP__";
cor_primaria = "__COR_PRIMARIA__";
cor_secundaria = "__COR_SECUNDARIA__";
cor_texto = "__COR_TEXTO__";

esp = 3;
alt_nome = 1.8;
tamanho = __TAMANHO_GERAL__;

// Letra sempre em Times New Roman, conforme solicitado
fonte_letra = "Times New Roman:style=Bold";
fonte_nome = "__FONTE_NOME__";

// Quadro/moldura fina
margem_moldura = 3.0;
largura_moldura = 1.6;
esp_moldura = 1.2;

// Apoio para ficar em pe (suporte traseiro)
prof_suporte = 13;
esp_suporte = 2.2;
alt_suporte = 12;

$fn = 120;

function tam_nome() = max(8, min(tamanho * 0.34, (tamanho * 2.25) / max(len(nome), 1)));
function y_base_nome() = -tamanho * 0.58;

module letra_2d() {
  offset(delta = 0.8)
    text(letra, size = tamanho, font = fonte_letra, halign = "center", valign = "center");
}

module nome_2d() {
  // Nome começa preso na letra e continua para fora, na base inferior
  translate([-(tamanho * 0.11), y_base_nome()])
    text(nome, size = tam_nome(), font = fonte_nome, halign = "left", valign = "baseline");
}

module arte_2d() {
  union() {
    letra_2d();
    offset(delta = 0.35) nome_2d();
  }
}

module base_3d() {
  linear_extrude(height = esp)
    arte_2d();
}

module nome_relevo() {
  translate([0, 0, esp - 0.05])
    linear_extrude(height = alt_nome)
      offset(delta = 0.2)
        nome_2d();
}

module moldura_2d() {
  difference() {
    offset(delta = margem_moldura + largura_moldura)
      hull()
        arte_2d();
    offset(delta = margem_moldura)
      hull()
        arte_2d();
  }
}

module moldura_3d() {
  linear_extrude(height = esp_moldura)
    moldura_2d();
}

module suporte_pe() {
  // Apoio traseiro tipo cavalete para manter a peca em pe
  y0 = y_base_nome() - (tam_nome() * 0.22);
  translate([0, y0, 0])
    rotate([90, 0, 0])
      linear_extrude(height = esp_suporte)
        polygon(points = [
          [-6, 0],
          [6, 0],
          [0, alt_suporte]
        ]);
}

union() {
  base_3d();
  nome_relevo();
  moldura_3d();
  suporte_pe();
}