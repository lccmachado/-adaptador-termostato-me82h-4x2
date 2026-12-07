/* ==========================================================================
   PLACA ADAPTADORA: TERMOSTATO (PADRÃO 86x86mm) -> CAIXA 4x2 (BRASIL)
   ========================================================================== */

// --- 1. DIMENSÕES DA PLACA EXTERNA (Cobre a caixa 4x2 e apoia o termostato) ---
placa_largura = 90;       // Largura total em mm (padrão termostato é ~86mm)
placa_altura = 122;       // Altura total em mm (cobre bem o espelho 4x2 de ~115-120mm)
placa_espessura = 3.5;    // Espessura da placa (mínimo 3mm para ter rigidez e embutir parafusos)
canto_raio = 4;           // Arredondamento dos cantos

// --- 2. FURAÇÃO DA CAIXA 4x2 NA PAREDE (Fixação da placa na caixa) ---
furo_4x2_distancia = 83.5; // Distância padrão entre furos da caixa 4x2 brasileira
furo_4x2_diametro = 4.2;   // Diâmetro para parafuso M4 / parafuso de tomada
escariado_diametro = 8.0;  // Rebaixo para esconder a cabeça do parafuso (não bater no termostato)
escariado_prof = 2.0;      // Profundidade do rebaixo

// --- 3. FURAÇÃO DO TERMOSTATO (Fixação da base metálica do termostato na placa) ---
// Padrão europeu/chinês (86x86) costuma ser 60mm na horizontal
furo_termo_distancia = 60.0; 
furo_termo_diametro = 3.2;   // Para parafuso M3.5 ou M3 (ou insert metálico)
orientacao_furo_termo = "horizontal"; // "horizontal" ou "vertical"

// --- 4. ABERTURA CENTRAL (Passagem dos fios) ---
abertura_largura = 48;
abertura_altura = 52;

// --- QUALIDADE DE RENDERIZAÇÃO ---
$fn = 60;

// ==========================================================================
// CONSTRUÇÃO DA PEÇA
// ==========================================================================

difference() {
    // Corpo principal da placa com cantos arredondados
    placa_base(placa_largura, placa_altura, placa_espessura, canto_raio);
    
    // 1. Furo central para passagem dos fios e encaixe traseiro do termostato
    translate([0, 0, -1])
        rounded_cube([abertura_largura, abertura_altura, placa_espessura + 2], r=3, center=true);
    
    // 2. Furos superiores e inferiores para prender na caixa 4x2 da parede
    for (y = [-furo_4x2_distancia/2, furo_4x2_distancia/2]) {
        translate([0, y, 0]) {
            // Furo passante
            cylinder(h = placa_espessura + 2, d = furo_4x2_diametro, center = true);
            // Escariado (rebaixo) na face frontal para a cabeça do parafuso ficar embutida
            translate([0, 0, placa_espessura/2 - escariado_prof/2 + 0.1])
                cylinder(h = escariado_prof + 0.2, d = escariado_diametro, center = true);
        }
    }
    
    // 3. Furos para prender a placa metálica do termostato
    if (orientacao_furo_termo == "horizontal") {
        for (x = [-furo_termo_distancia/2, furo_termo_distancia/2]) {
            translate([x, 0, 0])
                cylinder(h = placa_espessura + 2, d = furo_termo_diametro, center = true);
        }
    } else {
        for (y = [-furo_termo_distancia/2, furo_termo_distancia/2]) {
            translate([0, y, 0])
                cylinder(h = placa_espessura + 2, d = furo_termo_diametro, center = true);
        }
    }
}

// ==========================================================================
// MÓDULOS AUXILIARES
// ==========================================================================

module placa_base(w, h, t, r) {
    hull() {
        for (x = [-w/2 + r, w/2 - r]) {
            for (y = [-h/2 + r, h/2 - r]) {
                translate([x, y, 0])
                    cylinder(h = t, r = r, center = true);
            }
        }
    }
}

module rounded_cube(size, r, center=true) {
    hull() {
        for (x = [-size[0]/2 + r, size[0]/2 - r]) {
            for (y = [-size[1]/2 + r, size[1]/2 - r]) {
                translate([x, y, 0])
                    cylinder(h = size[2], r = r, center = center);
            }
        }
    }
}
