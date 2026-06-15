PImage fundo_grafico;
PImage titulo_grafico;
PImage graficoo;
PImage postitum;
PImage postitdois;

String textoGrafico  = "O uso excessivo do celular está diretamente ligado à saúde mental, pois mantém a mente em constante estímulo e exposta a uma grande quantidade de informações e notificações, o que pode causar sobrecarga mental, ansiedade, estresse e dificuldade para relaxar. Além disso, o uso frequente das redes sociais favorece a comparação com vidas idealizadas, o que pode gerar baixa autoestima, insegurança e insatisfação pessoal."
                     + "                                Como consequência, a pessoa pode desenvolver uma visão negativa de si mesma e do mundo, prejudicando o bem-estar emocional e até a qualidade de vida.";
String textoGrafico2 = "O doomscrolling (ou rolagem do apocalipse) é o hábito de continuar navegando por notícias negativas e conteúdos angustiantes nas redes sociais, mesmo que isso cause mal-estar.";

boolean mostrarCaixa = false;

float LARGURA_VIRTUAL = 1440;
float ALTURA_VIRTUAL  = 900;
float escalaX, escalaY;

void setup_Grafico() {
  fundo_grafico  = loadImage("fundo_grafico.png");
  titulo_grafico = loadImage("titulo_grafico.png");
  graficoo       = loadImage("graficoo.png");
  postitum       = loadImage("postitum.png");
  postitdois     = loadImage("postitdois.png");
}

void draw_Grafico() {
  escalaX = width  / LARGURA_VIRTUAL;
  escalaY = height / ALTURA_VIRTUAL;

  pushMatrix();
  scale(escalaX, escalaY);

  // Fundo
  image(fundo_grafico, 0, 0, LARGURA_VIRTUAL, ALTURA_VIRTUAL);

  // Título
  image(titulo_grafico, 270, -80, titulo_grafico.width * 1.2, titulo_grafico.height * 1.2);

  // Post-it Um
  image(postitum, 1080, 220, postitum.width * 0.75, postitum.height * 0.75);

  // Post-it Dois
  image(postitdois, 270, 450, postitdois.width * 0.6, postitdois.height * 0.6);

  // Porta-retrato branco
  fill(255);
  noStroke();
  rect(LARGURA_VIRTUAL - 785, 280, graficoo.width * 0.33 + 15, graficoo.height * 0.33 + 10, 15);

  // Gráfico por cima
  image(graficoo, LARGURA_VIRTUAL - 777, 285, graficoo.width * 0.33, graficoo.height * 0.33);

  // Texto 1
  fill(0);
  textSize(18);
  text(textoGrafico, 50, 325, 580, 400);

  // Texto 2
  fill(0);
  textSize(13);
  text(textoGrafico2, 666, 618, LARGURA_VIRTUAL - 990, ALTURA_VIRTUAL);

  // Botão Doomscrolling
  int btnW = 300;
  int btnH = 50;
  int btnX = int(LARGURA_VIRTUAL / 2) - btnW / 2;
  int btnY = int(ALTURA_VIRTUAL - 140);

  fill(100, 90, 180);
  noStroke();
  rect(btnX, btnY, btnW, btnH, 12);
  fill(255);
  textSize(18);
  textAlign(CENTER, CENTER);
  text("Quebre o Doomscrolling", btnX + btnW / 2, btnY + btnH / 2);
  textAlign(LEFT, TOP);

  // Caixa modal
  if (mostrarCaixa) {
    fill(0, 0, 0, 150);
    rect(0, 0, LARGURA_VIRTUAL, ALTURA_VIRTUAL);

    int caixaW = 600;
    int caixaH = 480;
    int caixaX = int(LARGURA_VIRTUAL / 2) - caixaW / 2;
    int caixaY = int(ALTURA_VIRTUAL  / 2) - caixaH / 2;

    fill(255);
    noStroke();
    rect(caixaX, caixaY, caixaW, caixaH, 16);

    fill(80, 60, 160);
    textSize(20);
    textAlign(CENTER, TOP);
    text("Como quebrar o ciclo do doomscrolling?", caixaX + 20, caixaY + 25, caixaW - 40, 60);

    fill(30);
    textSize(15);
    textAlign(LEFT, TOP);
    String conteudo =
      "1. Defina horários específicos para se informar:\n" +
      "Escolha momentos do dia para ver notícias e evite acesso constante.\n\n" +
      "2. Evite ler notícias negativas antes de dormir:\n" +
      "Isso pode agitar a mente e prejudicar o sono.\n\n" +
      "3. Selecione suas fontes de informação:\n" +
      "Prefira conteúdos confiáveis e evite sensacionalismo.\n\n" +
      "4. Alterne com conteúdo positivo ou educativo:\n" +
      "Isso ajuda a equilibrar sua percepção e reduzir impactos negativos.\n\n" +
      "5. Pratique pausas sem telas:\n" +
      "Ficar um tempo longe do celular ajuda a diminuir o estresse.\n\n" +
      "6. Cultive a resiliência emocional:\n" +
      "Meditação e atenção plena ajudam a lidar melhor com a ansiedade.";
    text(conteudo, caixaX + 30, caixaY + 90, caixaW - 60, caixaH - 110);

    // Botão X fechar
    fill(200, 60, 60);
    noStroke();
    rect(caixaX + caixaW - 40, caixaY + 10, 28, 28, 6);
    fill(255);
    textSize(16);
    textAlign(CENTER, CENTER);
    text("X", caixaX + caixaW - 26, caixaY + 24);
    textAlign(LEFT, TOP);
  }

  popMatrix();

  // Menu desenhado fora do scale() para ficar no tamanho correto
  textFont(fonte);
  drawMenu();
}

void mousePressedGrafico() {
  float mX = mouseX / escalaX;
  float mY = mouseY / escalaY;

  if (mostrarCaixa) {
    int caixaX = int(LARGURA_VIRTUAL / 2) - 300;
    int caixaY = int(ALTURA_VIRTUAL  / 2) - 240;

    if (mX > caixaX + 560 && mX < caixaX + 588 &&
        mY > caixaY + 10  && mY < caixaY + 38) {
      mostrarCaixa = false;
    }
  } else {
    int btnW = 300;
    int btnH = 50;
    int btnX = int(LARGURA_VIRTUAL / 2) - btnW / 2;
    int btnY = int(ALTURA_VIRTUAL - 140);

    if (mX > btnX && mX < btnX + btnW &&
        mY > btnY && mY < btnY + btnH) {
      mostrarCaixa = true;
    }
  }
}
