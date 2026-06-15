PImage fundo_hobbies_fisic;
PImage imgArgila;
PImage imgLeitura;
PImage imgJournal;
PImage imgtitulo;

boolean card1Virado = false;
boolean card2Virado = false;
boolean card3Virado = false;

float espaco_hobbies_fisic;
float totalLargura = 0;

float x1, x2, x3;
float alvoX1, alvoX2, alvoX3;

float startX_2 = 0;
float cardY = 0;

float cardW;
float cardH;
float aumento;
float descer;

float flip1 = 0, flip2 = 0, flip3 = 0;
float alvoFlip1 = 0, alvoFlip2 = 0, alvoFlip3 = 0;

float[] px = new float[18];
float[] py = new float[18];
float[] pspeed = new float[18];
float[] psize = new float[18];
float[] palpha = new float[18];

PFont fonteNormal;
PFont fonteTitulo;

void setuphmanuais() {
  fullScreen();
  setupHobbies_fisic();
}

void drawhmanuais() {
  draw_Hobbies_fisic();
}

void mousePressedhmanuais() {
  mousePressed_hobbies_fisic();
}

void setupHobbies_fisic() {
  cardW = width * 0.25;
  cardH = height * 0.53;
  espaco_hobbies_fisic = width * 0.05;
  aumento = width * 0.03;
  descer  = height * 0.03;

  fonteNormal = createFont("Arial", 16);
  fonteTitulo = createFont("Arial Bold", 18);

  fundo_hobbies_fisic = loadImage("fundohelena.jpeg");
  imgArgila  = loadImage("imgArgila.png");
  imgLeitura = loadImage("imgLeitura.png");
  imgJournal = loadImage("imgJournal.png");
  imgtitulo  = loadImage("titulohelena.png");

  x1 = width + 300;
  x2 = width + 500;
  x3 = width + 700;

  totalLargura = 3 * cardW + 2 * espaco_hobbies_fisic;
  startX_2 = width / 2 - totalLargura / 2;
  cardY = height / 2 - cardH / 2;

  alvoX1 = startX_2;
  alvoX2 = startX_2 + (cardW + espaco_hobbies_fisic);
  alvoX3 = startX_2 + 2 * (cardW + espaco_hobbies_fisic);

  for (int i = 0; i < px.length; i++) {
    px[i] = random(width);
    py[i] = random(height);
    pspeed[i] = random(0.2, 0.8);
    psize[i] = random(4, 14);
    palpha[i] = random(60, 150);
  }
}

String textoArgila =
  "Argila\n\n" +
  "Dificuldade: baixa\n\n" +
  "Criativa e terapeutica\n\n" +
  "Beneficio motor\n" +
  "Trabalha a coordenacao\n" +
  "motora fina.\n\n" +
  "Efeito calmante\n" +
  "Ativa o sistema nervoso\n" +
  "parassimpatico.\n\n" +
  "Material\n" +
  "So argila e uma\n" +
  "superficie plana.";

String textoLeitura =
  "Leitura\n\n" +
  "Dificuldade: varia\n\n" +
  "Habito cognitivo\n\n" +
  "Antistresse\n" +
  "6 min reduzem o\n" +
  "estresse em 68%.\n\n" +
  "Beneficios\n" +
  "Melhora concentracao\n" +
  "e empatia.\n\n" +
  "Como comecar\n" +
  "Leia o que voce\n" +
  "realmente gosta.";

String textoJournal =
  "Journaling de colagem\n\n" +
  "Dificuldade: baixa\n\n" +
  "Expressivo e terapeutico\n\n" +
  "O que e\n" +
  "Recorta imagens e\n" +
  "monta paginas.\n\n" +
  "No cerebro\n" +
  "Organiza emocoes\n" +
  "visualmente.\n\n" +
  "Material\n" +
  "Revistas, tesoura\n" +
  "e cola.";

void draw_Hobbies_fisic() {
  image(fundo_hobbies_fisic, 0, 0, width, height);
  drawMenu();
  atualizarParticulas();

  float tituloW = width * 0.40;
  float proporcao = (float) imgtitulo.height / imgtitulo.width;
  float tituloH = tituloW * proporcao;
  image(imgtitulo, width/2 - tituloW/2, height * -0.06, tituloW, tituloH);

  float pulso = sin(frameCount * 0.04) * 3;
  textFont(fonteNormal);
  textAlign(CENTER, TOP);
  textSize(height * 0.018);
  fill(80, 40, 100, 180);
  text("clique nos cards para descobrir mais", width/2, height * 0.10 + pulso);

  totalLargura = 3 * cardW + 2 * espaco_hobbies_fisic;
  startX_2 = width/2 - totalLargura/2;
  cardY = height/2 - cardH/2;

  x1 = lerp(x1, alvoX1, 0.07);
  x2 = lerp(x2, alvoX2, 0.07);
  x3 = lerp(x3, alvoX3, 0.07);

  flip1 = lerp(flip1, alvoFlip1, 0.12);
  flip2 = lerp(flip2, alvoFlip2, 0.12);
  flip3 = lerp(flip3, alvoFlip3, 0.12);

  desenharCard(x1, cardY, imgArgila,  textoArgila,  flip1, 1);
  desenharCard(x2, cardY, imgLeitura, textoLeitura, flip2, 2);
  desenharCard(x3, cardY, imgJournal, textoJournal, flip3, 3);
}

void atualizarParticulas() {
  noStroke();
  for (int i = 0; i < px.length; i++) {
    py[i] -= pspeed[i];
    if (py[i] < -20) {
      py[i] = height + 10;
      px[i] = random(width);
    }
    fill(200, 160, 220, palpha[i]);
    ellipse(px[i], py[i], psize[i], psize[i]);
  }
}

void desenharCard(float x, float y, PImage img, String texto, float flip, int id) {
  boolean hover =
    mouseX > x && mouseX < x + cardW + aumento &&
    mouseY > y + descer && mouseY < y + descer + cardH + aumento;

  float elevacao = hover ? -10 : 0;
  float escala = hover ? 1.04 : 1.0;
  float largura = (cardW + aumento) * escala;
  float altura  = (cardH + aumento) * escala;
  float offsetX = (largura - (cardW + aumento)) / 2;
  float offsetY = (altura  - (cardH + aumento)) / 2;

  float cx = x - offsetX + largura / 2;
  float cy = y + descer - offsetY + altura / 2 + elevacao;

  fill(0, hover ? 70 : 40);
  noStroke();
  rect(cx - largura/2 + 10, cy - altura/2 + 12, largura, altura, 18);

  float espelhamento = cos(flip);

  pushMatrix();
  translate(cx, cy + elevacao);
  scale(espelhamento, 1);

  if (flip < PI / 2) {
    image(img, -largura/2 - 20, -altura/2 - 20, largura + 40, altura + 40);

    if (hover) {
      fill(255, 255, 255, 30);
      noStroke();
      rect(-largura/2, -altura/2, largura, altura, 18);
    }

    desenharBadge(id, largura, altura);

  } else {
    scale(-1, 1);

    int corFundoR, corFundoG, corFundoB;
    int corTituloR, corTituloG, corTituloB;
    int corTextoR, corTextoG, corTextoB;
    int corBordaR, corBordaG, corBordaB;

    if (id == 1) {
      corFundoR=245; corFundoG=235; corFundoB=255;
      corTituloR=80; corTituloG=50; corTituloB=160;
      corTextoR=60;  corTextoG=40;  corTextoB=100;
      corBordaR=180; corBordaG=150; corBordaB=220;
    } else if (id == 2) {
      corFundoR=230; corFundoG=242; corFundoB=255;
      corTituloR=20; corTituloG=80; corTituloB=160;
      corTextoR=30;  corTextoG=60;  corTextoB=120;
      corBordaR=140; corBordaG=180; corBordaB=230;
    } else {
      corFundoR=230; corFundoG=248; corFundoB=230;
      corTituloR=40; corTituloG=110; corTituloB=50;
      corTextoR=30;  corTextoG=80;  corTextoB=40;
      corBordaR=140; corBordaG=210; corBordaB=150;
    }

    fill(corFundoR, corFundoG, corFundoB);
    stroke(corBordaR, corBordaG, corBordaB);
    strokeWeight(2);
    rect(-largura/2, -altura/2, largura, altura, 18);
    noStroke();

    fill(corBordaR, corBordaG, corBordaB);
    rect(-largura/2, -altura/2, largura, altura * 0.08, 18, 18, 0, 0);

    stroke(corBordaR, corBordaG, corBordaB);
    strokeWeight(1);
    line(-largura/2 + 16, -altura/2 + altura * 0.12,
          largura/2 - 16, -altura/2 + altura * 0.12);
    noStroke();

    String[] linhas = texto.split("\n");
    float ty = -altura/2 + altura * 0.14;
    textAlign(LEFT, TOP);

    for (int i = 0; i < linhas.length; i++) {
      String linha = linhas[i];
      if (linha.equals("")) {
        ty += altura * 0.018;
        continue;
      }

      if (i == 0) {
        textFont(fonteTitulo);
        fill(corTituloR, corTituloG, corTituloB);
        textSize(height * 0.026);
        text(linha, -largura/2 + 18, ty, largura - 36, altura);
        ty += height * 0.034;

      } else if (linha.startsWith("Dificuldade")) {
        textFont(fonteNormal);
        fill(corTextoR, corTextoG, corTextoB);
        textSize(height * 0.016);
        text(linha, -largura/2 + 18, ty, largura - 36, altura);
        ty += height * 0.024;

      } else if (linha.length() < 26 && i > 2) {
        textFont(fonteTitulo);
        fill(corTituloR, corTituloG, corTituloB);
        textSize(height * 0.019);
        text(linha, -largura/2 + 18, ty, largura - 36, altura);
        ty += height * 0.026;

      } else {
        textFont(fonteNormal);
        fill(corTextoR, corTextoG, corTextoB);
        textSize(height * 0.016);
        text(linha, -largura/2 + 18, ty, largura - 36, altura);
        ty += height * 0.022;
      }
    }

    textFont(fonteNormal);
    fill(corTextoR, corTextoG, corTextoB, 150);
    textAlign(CENTER, BOTTOM);
    textSize(height * 0.013);
    text("clique para fechar", 0, altura/2 - 10);
  }

  popMatrix();
}

void desenharBadge(int id, float largura, float altura) {
  String[] labels = {"criativo", "cognitivo", "expressivo"};
  int[][] cores = {
    {180, 140, 220},
    {100, 160, 220},
    {120, 190, 130}
  };

  String label = labels[id - 1];
  int r = cores[id-1][0];
  int g = cores[id-1][1];
  int b = cores[id-1][2];

  textFont(fonteNormal);
  textSize(height * 0.014);
  float bw = textWidth(label) + 24;
  float bh = height * 0.036;
  float bx = largura/2 - bw - 10;
  float by = -altura/2 + 10;

  fill(r, g, b);
  noStroke();
  rect(bx, by, bw, bh, bh/2);

  fill(255);
  textAlign(CENTER, CENTER);
  text(label, bx + bw/2, by + bh/2);
}

void mousePressed_hobbies_fisic() {
  if (mouseX > x1 && mouseX < x1 + cardW + aumento &&
      mouseY > cardY + descer && mouseY < cardY + descer + cardH + aumento) {
    alvoFlip1 = (alvoFlip1 == 0) ? PI : 0;
    card1Virado = !card1Virado;
  }

  if (mouseX > x2 && mouseX < x2 + cardW + aumento &&
      mouseY > cardY + descer && mouseY < cardY + descer + cardH + aumento) {
    alvoFlip2 = (alvoFlip2 == 0) ? PI : 0;
    card2Virado = !card2Virado;
  }

  if (mouseX > x3 && mouseX < x3 + cardW + aumento &&
      mouseY > cardY + descer && mouseY < cardY + descer + cardH + aumento) {
    alvoFlip3 = (alvoFlip3 == 0) ? PI : 0;
    card3Virado = !card3Virado;
  }
}
