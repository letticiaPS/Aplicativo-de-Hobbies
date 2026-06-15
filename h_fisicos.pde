PImage img1_atvd_fisic, img2_atvd_fisic, img3, tituloHFisicos, imgBackground, advantagesPImage, imgTitulo;

color[] cardBgColors = { color(234, 243, 222), color(230, 241, 251), color(251, 234, 240) };
color[] iconTints    = { color(59, 109, 17),   color(24, 95, 165),   color(153, 53, 86)  };
color OVERLAY_BG     = color(83, 74, 183, 210);
color OVERLAY_LABEL  = color(175, 169, 236);
color OVERLAY_TEXT   = color(238, 237, 254);
color CARD_BG        = color(255);
color TITLE_COLOR    = color(44, 44, 42);
color HINT_COLOR     = color(136, 135, 128);
color PAGE_BG        = color(240, 237, 224);
color ACCENT_COLOR   = color(127, 119, 221);

//  }
// animação hover
float[] cardOffsetY    = { 0, 0, 0 };
float[] cardTargetY    = { 0, 0, 0 };

float CardW, CardH;   
// ── VARIÁVEIS GLOBAIS NOVAS (adicionar junto das outras) ─────────────────────
float[] cardScale       = { 1, 1, 1 };
float[] cardScaleTarget = { 1, 1, 1 };
float[] cardGlow        = { 0, 0, 0 };
int[]   clickTimer      = { 0, 0, 0 };
boolean[] cardFlipped   = { false, false, false };
float[] flipAngle       = { 0, 0, 0 };
float[] flipTarget      = { 0, 0, 0 };
int     selectedCard    = -1;
float   expandAnim      = 0;
float   expandTarget    = 0;
float[] particleX     = new float[60];
float[] particleY     = new float[60];
float[] particleVX    = new float[60];
float[] particleVY    = new float[60];
float[] particleLife  = new float[60];
color[] particleColor = new color[60];
boolean particlesActive = false;

String[] curiosidades = {
  "Apenas 20 min de caminhada na natureza reduzem o cortisol em até 21% e melhoram o humor por horas.",
  "Atletas amadores têm 35% menos risco de depressão do que sedentários — o esporte treina mente e corpo.",
  "Dançar 3x por semana é um dos melhores exercícios para o cérebro segundo a Alzheimer's Association."
};
String[] titulos = {
  "Exercícios ao ar livre",
  "Esportes",
  "Dança"
};
String[] resumos = {
  "Escalar montanhas, caminhar por trilhas, pedalar em parques ou praticar atividades leves como caminhar na praia. Ideais para quem ama a combinação de exercícios com o contato com a natureza.",
  "Atividades físicas estruturadas por regras, com objetivo de superar limites — sejam os do próprio corpo ou de um adversário. Modalidades individuais e coletivas, cada uma com habilidades específicas.",
  "Expressão artística e cultural que usa o movimento do corpo como linguagem. Do entretenimento casual ao alto rendimento, com estilos que variam do clássico ao urbano."
};
String[] vantagens = {
  "• Reduz ativamente a ruminação mental\n• Promove mindfulness espontâneo\n• Fortalece pernas, glúteos e core",
  "• Desenvolve resiliência\n• Senso de superação pessoal\n• Redução do estresse",
  "• Exercita memória e concentração\n• Prevenção do declínio cognitivo\n• Melhora da flexibilidade"
};


void setup_Atvd_fisic() {

  // carregamento das imagens
  img1_atvd_fisic = loadImage("sports.png");
  img2_atvd_fisic = loadImage("physicActivity.png");
  img3 = loadImage("theater.png");
  imgTitulo = loadImage("titulo_HFisicos.png");

  imgBackground = loadImage("background.png");
 

  textFont(fonte);
}



void drawAtvdfisic() {
  background(#E8DFC8);
  image(imgBackground, 0, 0, width, height);

  // título com acento laranja
  noStroke();
  fill(#B8621A);
  rect(width/11, height/9, 4, 40, 2);

  float gap    = width / 20.0;
  CardW = (width - gap * 4) / 3.5;
   CardH = CardW * 1.18;
  float startX = (width - (3*CardW + 2*gap)) / 2.0;
  float startY = height / 3.7;
  float imgArea = CardW * 0.72;

  PImage[] imgs = { img2_atvd_fisic, img1_atvd_fisic, img3 };

  // cores das sombras geométricas por card
  color[] shadow1 = { color(192,84,24),  color(42,74,138),   color(106,42,106)  };
  color[] shadow2 = { color(26,26,26),   color(26,26,26),    color(26,26,26)    };

  imageMode(CENTER);
  image(imgTitulo, width/2, height * 0.15, width/3, height/5);
  imageMode(CORNER); // volta pro modo padrão para não quebrar os outros draws
  for (int i = 0; i < 3; i++) {
    float cx = startX + i * (CardW + gap);
    float cy = startY;

    boolean hover =
      mouseX > cx && mouseX < cx + CardW &&
      mouseY > cy + cardOffsetY[i] && mouseY < cy + cardOffsetY[i] + CardH
      && selectedCard == -1;

    cardTargetY[i] = hover ? -8 : 0;
    cardOffsetY[i] = lerp(cardOffsetY[i], cardTargetY[i], 0.10);
    cardScale[i]   = lerp(cardScale[i], cardScaleTarget[i], 0.15);
    if (clickTimer[i] > 0) { clickTimer[i]--; if (clickTimer[i]==0) cardScaleTarget[i]=1.0; }
    flipAngle[i]   = lerp(flipAngle[i], flipTarget[i], 0.10);

    if (selectedCard == i) continue;

    float ry = cy + cardOffsetY[i];
    float shakeOff = (clickTimer[i]>0) ? sin(clickTimer[i]*1.8)*4 : 0;

    pushMatrix();
    translate(cx + CardW/2 + shakeOff, ry + CardH/2);
    scale(cardScale[i]);

    boolean showBack = (flipAngle[i] > 90);
    float visAngle  = showBack ? flipAngle[i] - 180 : flipAngle[i];
    float scaleX    = abs(cos(radians(visAngle)));

    // sombra do card
    drawShadow(-CardW/2, -CardH/2, CardW, CardH, hover ? 22 : 8);

    pushMatrix();
    scale(scaleX, 1);

    if (!showBack) {
      // ── fundo papel envelhecido ────────────────────────────────────────────
      noStroke();
      fill(#E8DAC0);
      rect(-CardW/2, -CardH/2, CardW, CardH, 3);

      // ── sombras geométricas (triângulos) ──────────────────────────────────
      // triângulo 1 (cor principal)
      fill(red(shadow1[i]), green(shadow1[i]), blue(shadow1[i]), 190);
      triangle(
        -CardW/2 + CardW*0.20, -CardH/2 + imgArea,
        -CardW/2 + CardW*0.53, -CardH/2 + imgArea*0.32,
        -CardW/2 + CardW*0.87, -CardH/2 + imgArea
      );
      // triângulo 2 (escuro)
      fill(red(shadow2[i]), green(shadow2[i]), blue(shadow2[i]), 140);
      triangle(
        -CardW/2 + CardW*0.37, -CardH/2 + imgArea,
        -CardW/2 + CardW*0.67, -CardH/2 + imgArea*0.39,
        -CardW/2 + CardW,      -CardH/2 + imgArea
      );
      // triângulo 3 (cor, mais suave)
      fill(red(shadow1[i]), green(shadow1[i]), blue(shadow1[i]), 100);
     triangle(
  -CardW/2,              -CardH/2 + imgArea,
  -CardW/2 + CardW*0.27, -CardH/2 + imgArea*0.43,
  -CardW/2 + CardW*0.57, -CardH/2 + imgArea
);

      // ── imagem em sépia ───────────────────────────────────────────────────
      tint(180, 155, 110);    
      image(imgs[i], -CardW/2, -CardH/2, CardW, imgArea);// tom sépia
      noTint();

      // ── borda rasgada (simulada com linha irregular) ──────────────────────
     // ── borda rasgada ──────────────────────────────────────────────────────
fill(#EAE0C8);
noStroke();
beginShape();
float tornY = -CardH/2 + imgArea;
// linha de base (embaixo da imagem)
vertex(-CardW/2, tornY + 18);
float xx = -CardW/2;
while (xx < CardW/2) {
  float step = random(6, 16);
  vertex(xx + step, tornY - random(4, 16));  // dentes para CIMA, na borda da imagem
  xx += step;
}
vertex(CardW/2, tornY + 18);
vertex(CardW/2, CardH/2);   // vai até embaixo do card
vertex(-CardW/2, CardH/2);
endShape(CLOSE);

      // ── mancha de café (decorativa) ───────────────────────────────────────
      noStroke();
      float coffeeX = (i==1) ? -CardW/2 + CardW*0.12 : CardW/2 - CardW*0.15;
      float coffeeY = -CardH/2 + CardH*0.10;
      fill(107, 58, 16, 30);
      ellipse(coffeeX, coffeeY, 28, 26);
      fill(107, 58, 16, 15);
      ellipse(coffeeX + 2, coffeeY + 1, 36, 33);

      // ── carimbo vintage ───────────────────────────────────────────────────
      pushMatrix();
      translate(CardW/2 - 28, -CardH/2 + 18);
      rotate(radians(-8));
      stroke(#B8621A, 140); strokeWeight(1.2);
      noFill();
      rect(-18, -8, 36, 16, 2);
      fill(#B8621A, 140);
      textAlign(CENTER, CENTER);
      textSize(7);
      String[] stamps = {"NATUREZA", "ESPORTE", "ARTE"};
      text(stamps[i], 0, 0);
      popMatrix();
      noStroke();
      
      // título do card
textFont(fonte);
textSize(20);
text("----------------+----------------", -CardW/2 + 14, -CardH/2 + imgArea + 30, CardW - 28, 44);

// divisor ✦
textFont(fonte);
fill(#8C6E40, 180);
textAlign(CENTER, TOP);
textSize(10);
text("✦", 0, -CardH/2 + imgArea + 66);

// hint
textFont(fonte);
fill(hover ? #B8621A : #7A6040);
textAlign(LEFT, TOP);
textSize(12);


      // ── overlay hover ─────────────────────────────────────────────────────
      if (hover) {
        fill(30, 18, 5, 210);
        rect(-CardW/2, -CardH/2, CardW, CardH, 3);

        fill(#D4A85A);
        textAlign(LEFT, TOP);
        textSize(27);
        text("DESCRIÇÃO", -CardW/2 + 14, -CardH/2 + 14);

        fill(#EDE3CC);
        textSize(20);
        text(resumos[i], -CardW/2 + 14, -CardH/2 + 40, CardW - 28, imgArea * 0.40);

        fill(#D4A85A);
        textSize(27);
        text("VANTAGENS", -CardW/2 + 14, -CardH/2 + imgArea * 0.52);

        fill(#EDE3CC);
        textSize(20);
        text(vantagens[i], -CardW/2 + 14, -CardH/2 + imgArea * 0.60, CardW - 28, imgArea * 0.36);
      }

      // ── rodapé ────────────────────────────────────────────────────────────
      fill(#2A1F0E);
      textAlign(LEFT, TOP);
      textSize(27);
      text(titulos[i], -CardW/2 + 14, -CardH/2 + imgArea + 20, CardW - 28, 46);

      // divisor ✦
      fill(#8C6E40, 180);
      textAlign(CENTER, TOP);
      textSize(10);
      text("✦", 0, -CardH/2 + imgArea + 62);

      fill(hover ? #B8621A : #7A6040);
      textAlign(LEFT, TOP);
      textSize(12);
      text(hover ? "Clique para expandir ↗" : "Passe o mouse para detalhes",
           -CardW/2 + 14, -CardH/2 + imgArea + 76);
     

    } else {
      // ── verso do card ─────────────────────────────────────────────────────
      fill(#2A1F0E);
      rect(-CardW/2, -CardH/2, CardW, CardH, 3);
      fill(#D4A85A);
      textAlign(CENTER, TOP);
      textSize(10);
      text("✦  SABIA QUE...  ✦", 0, -CardH/2 + 20);
      fill(#EDE3CC);
      textSize(14);
      textAlign(LEFT, TOP);
     
      fill(#8C6E40);
      textAlign(CENTER, BOTTOM);
      textSize(11);
      text("Clique para voltar", 0, CardH/2 - 14);
    }

    popMatrix();
    popMatrix();
  }

  // partículas, expansão e drawMenu() — mantidos da versão anterior
  drawParticles();
  drawExpandedCard();
  drawMenu();
}

// ── mousePressed (adicionar no mousePressed() global do sketch) ───────────────
void mousePressed_Atvd() {
  float gap    = width / 20.0;
  float startX = (width - (3*CardW + 2*gap)) / 2.0;
  float startY = height / 4.8;

  // fecha se clicou fora do card expandido
  if (selectedCard != -1) {
     float ew = CardW * (1 + 0.9);
  float eh = CardH * (1 + 0.9);

  // clicou no botão ✕
  if (mouseX > width/2 + ew/2 - 45 && mouseX < width/2 + ew/2 - 15 &&
      mouseY > height/2 - eh/2 + 10 && mouseY < height/2 - eh/2 + 40) {
    selectedCard = -1;
    expandTarget = 0;
    return;
  }

  // clicou fora
  if (mouseX < width/2 - ew/2 || mouseX > width/2 + ew/2 ||
      mouseY < height/2 - eh/2 || mouseY > height/2 + eh/2) {
    selectedCard = -1;
    expandTarget = 0;
  }
  return;
  }

  for (int i = 0; i < 3; i++) {
    float cx = startX + i * (CardW + gap);
    float cy = startY + cardOffsetY[i];

    if (mouseX > cx && mouseX < cx + CardW &&
        mouseY > cy && mouseY < cy + CardH) {

      // pulso de escala
      cardScaleTarget[i] = 0.92;
      clickTimer[i]      = 8;

      // expande o card
      selectedCard = i;
      expandTarget = 1;

      // partículas
      spawnParticles(cx + CardW/2, cy + CardH/2, i);
    }
  }
}

void spawnParticles(float ox, float oy, int idx) {
  particlesActive = true;
  color[] shadow1 = { color(192,84,24), color(42,74,138), color(106,42,106) };
  for (int p = 0; p < 60; p++) {
    float angle = random(TWO_PI);
    float speed = random(2, 7);
    particleX[p]    = ox;
    particleY[p]    = oy;
    particleVX[p]   = cos(angle) * speed;
    particleVY[p]   = sin(angle) * speed - random(1, 3);
    particleLife[p] = random(0.6, 1.0);
    particleColor[p] = lerpColor(shadow1[idx], color(255), random(0.2, 0.6));
  }
}
// ── drawParticles() ───────────────────────────────────────────────────────────
void drawParticles() {
  if (!particlesActive) return;
  boolean anyAlive = false;
  for (int p = 0; p < 60; p++) {
    if (particleLife[p] > 0) {
      anyAlive        = true;
      particleX[p]   += particleVX[p];
      particleY[p]   += particleVY[p];
      particleVY[p]  += 0.18;
      particleLife[p] -= 0.025;
      noStroke();
      fill(red(particleColor[p]), green(particleColor[p]),
           blue(particleColor[p]), particleLife[p] * 255);
      ellipse(particleX[p], particleY[p], particleLife[p] * 10, particleLife[p] * 10);
    }
  }
  if (!anyAlive) particlesActive = false;
}
// ── drawExpandedCard() ────────────────────────────────────────────────────────
void drawExpandedCard() {
  expandAnim = lerp(expandAnim, expandTarget, 0.10);
  if (expandAnim <= 0.01 || selectedCard == -1) return;

  int i    = selectedCard;
  float ew = CardW * (1 + expandAnim * 0.9);
  float eh = CardH * (1 + expandAnim * 0.9);

  color[] shadow1 = { color(192,84,24), color(42,74,138), color(106,42,106) };
  color[] shadow2 = { color(26,26,26),  color(26,26,26),  color(26,26,26)  };
  PImage[] imgs   = { img2_atvd_fisic, img1_atvd_fisic, img3 };
  String[] stamps = { "NATUREZA", "ESPORTE", "ARTE" };

  // fundo escurecido
  noStroke();
  fill(0, 0, 0, expandAnim * 160);
  rect(0, 0, width, height);

  pushMatrix();
  translate(width/2.0, height/2.0);
  drawShadow(-ew/2, -eh/2, ew, eh, 28);

  // papel envelhecido
  noStroke();
  fill(#E8DAC0);
  rect(-ew/2, -eh/2, ew, eh, 4);

  // sombras geométricas no cabeçalho
  float imgH = eh * 0.42;
  fill(red(shadow1[i]), green(shadow1[i]), blue(shadow1[i]), 190);
  triangle(-ew/2 + ew*0.20, -eh/2 + imgH,
           -ew/2 + ew*0.53, -eh/2 + imgH*0.32,
           -ew/2 + ew*0.87, -eh/2 + imgH);
  fill(red(shadow2[i]), green(shadow2[i]), blue(shadow2[i]), 140);
  triangle(-ew/2 + ew*0.37, -eh/2 + imgH,
           -ew/2 + ew*0.67, -eh/2 + imgH*0.39,
           -ew/2 + ew,      -eh/2 + imgH);
  fill(red(shadow1[i]), green(shadow1[i]), blue(shadow1[i]), 100);
  triangle(-ew/2,            -eh/2 + imgH,
           -ew/2 + ew*0.27,  -eh/2 + imgH*0.43,
           -ew/2 + ew*0.57,  -eh/2 + imgH);

  // imagem sépia
  tint(180, 155, 110);
  image(imgs[i], -ew/2, -eh/2, ew, imgH);
  noTint();

  // borda rasgada
  fill(#E8DAC0);
  noStroke();
  beginShape();
  float tornY = -eh/2 + imgH;
  vertex(-ew/2, tornY + 14);
  float xx = -ew/2;
  while (xx < ew/2) {
    float step = random(8, 20);
    vertex(xx + step, tornY + random(0, 14));
    xx += step;
  }
  vertex(ew/2, tornY + 14);
  vertex(ew/2, tornY);
  vertex(-ew/2, tornY);
  endShape(CLOSE);

  // carimbo
  pushMatrix();
  translate(ew/2 - 34, -eh/2 + 20);
  rotate(radians(-8));
  stroke(#B8621A, 140); strokeWeight(1.2);
  noFill();
  rect(-22, -10, 44, 20, 2);
  fill(#B8621A, 140);
  textAlign(CENTER, CENTER);
  textSize(8);
  text(stamps[i], 0, 0);
  popMatrix();
  noStroke();

  // título
  fill(#2A1F0E);
  textAlign(LEFT, TOP);
  textSize(int(40 * expandAnim));
  text(titulos[i], -ew/2 + 22, -eh/2 + imgH + 16);

  // separador
  stroke(#8C6E40, 100); strokeWeight(0.5);
  line(-ew/2 + 22, -eh/2 + imgH + 54, ew/2 - 22, -eh/2 + imgH + 54);
  
  noStroke();
   fill(#D4A85A);
  textSize(int(35 * expandAnim));
  text("DESCRIÇÃO", -ew/2 + 22, -eh/2 + imgH + eh * 0.19);


  // descrição
  fill(#5A4020);
  textAlign(LEFT, TOP);
  textSize(int(25 * expandAnim));
  text(resumos[i], -ew/2 + 22, -eh/2 + imgH + 64, ew - 44, eh * 0.22);

  // label vantagens
  fill(#D4A85A);
  textSize(int(35 * expandAnim));
  text("VANTAGENS", -ew/2 + 22, -eh/2 + imgH + eh * 0.37);

  // vantagens
  fill(#2A1F0E);
  textSize(int(30 * expandAnim));
  text(vantagens[i], -ew/2 + 22, -eh/2 + imgH + eh * 0.43, ew - 44, eh * 0.22);

// botão fechar — X no canto superior direito
boolean hoverClose = 
  mouseX > width/2 + ew/2 - 45 && mouseX < width/2 + ew/2 - 15 &&
  mouseY > height/2 - eh/2 + 10 && mouseY < height/2 - eh/2 + 40;

fill(hoverClose ? #D4A85A : #2A1F0E);
rect(ew/2 - 40, -eh/2 + 10, 30, 30, 4);
fill(hoverClose ? #2A1F0E : #D4A85A);
textAlign(CENTER, CENTER);
textSize(15);
text("✕", ew/2 - 25, -eh/2 + 25);

  // dica fechar
  fill(#8C6E40);
  textAlign(CENTER, BOTTOM);
  textSize(12);
  text("Clique fora para fechar", 0, eh/2 - 12);

  popMatrix();
}
// sombra simulada com retângulos semitransparentes
void drawShadow(float x, float y, float w, float h, float blur) {
  noStroke();
  for (int i = 0; i < 6; i++) {
    float alpha = map(i, 0, 6, 18, 2);
    float expand = map(i, 0, 6, 0, blur);
    fill(0, 0, 0, alpha);
    rect(x - expand / 2, y + 3 + i * 1.5, w + expand, h + expand / 2, 14 + expand / 2);
  }
}
