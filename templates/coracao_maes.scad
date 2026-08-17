// Modelo de chaveiro coração com nome
nome = "__NOME_MVP__";
fonte_geral = "Arial:style=Bold";

// Dimensoes principais
largura = 90;
altura = 85;
esp = 3;
alt_nome = 1.8;

// Acabamento
borda = 3;
rebaixo = 1;

// Furo interno no proprio coracao
furo_d = 4.0;
furo_x = -largura * 0.22;
furo_y = altura * 0.23;

$fn = 120;

// --------------------------
// Geometria base do coracao
// --------------------------
module coracao_2d() {
    scale([largura / 34, altura / 32])
    polygon(points = [
        for (t = [0 : 2 : 360])
            let (
                x = 16 * pow(sin(t), 3),
                y = 13*cos(t) - 5*cos(2*t) - 2*cos(3*t) - cos(4*t)
            )
            [x, y]
    ]);
}

module corpo_chaveiro_2d() {
    coracao_2d();
}

// --------------------------
// Base 3D com rebaixo interno
// --------------------------
module base_3d() {
    difference() {
        linear_extrude(height = esp)
            corpo_chaveiro_2d();

        translate([0, 0, esp - rebaixo])
            linear_extrude(height = rebaixo + 0.2)
                offset(delta = -borda)
                    coracao_2d();
    }
}

// --------------------------
// Nome dentro da area util
// --------------------------
module nome_relevo() {
    largura_util = largura * 0.56;
    altura_util = altura * 0.18;

    // Ajuste mais agressivo para nomes longos, evitando corte.
    tamanho = max(4.2, min(
        altura_util,
        largura_util / max(len(nome) * 0.70, 1)
    ));

    texto_y = -altura * 0.09;

    translate([0, texto_y, esp - rebaixo + 0.2])
        linear_extrude(height = alt_nome)
            offset(delta = 0.2)
                text(
                    nome,
                    size = tamanho,
                    font = fonte_geral,
                    halign = "center",
                    valign = "center",
                    spacing = 0.92
                );
}

// --------------------------
// Montagem final
// --------------------------
difference() {
    union() {
        base_3d();
        nome_relevo();
    }

    // Furo real dentro do coracao (na lobe esquerda).
    translate([furo_x, furo_y, -0.1])
        cylinder(d = furo_d, h = esp + alt_nome + 0.4, $fn = 96);
}
