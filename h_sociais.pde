
PImage fundo_hobbie_social;
PImage titulo_hobbie_social;

PImage imgJogo;
PImage imgLeitura2;
PImage imgVoluntario;
PImage imgTeatro_em_grupo;
PImage imgCulinaria_social;
PImage imgEsportes_em_grupo;

int imagemSelecionada = 0;
boolean cursorMao     = false;

int Retl;
int RetA;
int espaco;
int startX;
int startY;
int totalW;

int paginaAtual    = 0;
int cardsPorPagina = 3;
int totalHobbies   = 6;

float setaEsqX, setaDirX, setaY, setaW, setaH;

float[] scaleAtual  = {1.0, 1.0, 1.0, 1.0, 1.0, 1.0};
float[] scaleTarget = {1.0, 1.0, 1.0, 1.0, 1.0, 1.0};

String[] nomesHobbies = {
  "Jogos de Tabuleiro",
  "Clube do Livro",
  "Voluntariado",
  "Teatro",
  "Culinária em Grupo",
  "Esportes em Equipe"
};

String[] textos = {
  "Reunir pessoas ao redor de um jogo cria momentos de leveza e conexão genuína. Partidas podem ser organizadas em casa, cafés ou clubes especializados, com jogos para todos os gostos e níveis. Não é preciso experiência — basta vontade de se divertir junto.",
  "Um grupo que se reúne regularmente para ler e debater histórias. Pode acontecer presencialmente ou online, com encontros mensais e livros escolhidos coletivamente. Estimula a empatia, a escuta ativa e conversas que vão além do superficial.",
  "Dedicar tempo a uma causa cria um senso profundo de propósito e pertencimento. Pode ser feito em ONGs, hospitais, escolas ou projetos comunitários, com a frequência que couber na sua rotina. Pequenas ações geram grandes impactos.",
  "Participar de um grupo de teatro desenvolve expressão corporal, voz e confiança. Companhias amadoras aceitam iniciantes e os ensaios em si já são momentos de troca e alegria. Uma ótima forma de sair da rotina e se reconectar consigo mesmo.",
  "Cozinhar junto transforma uma tarefa cotidiana em experiência social rica. Grupos se reúnem para aprender receitas, experimentar culinárias diferentes e compartilhar refeições. Fortalece vínculos e ainda resulta em algo delicioso.",
  "Praticar esportes coletivos como futebol, vôlei ou basquete une saúde física e social. Times amadores se formam em parques, academias e centros esportivos. A cooperação em quadra cria amizades que vão muito além do jogo."
};

String[] dificuldades = {
  "Fácil a Moderado",
  "Fácil",
  "Fácil",
  "Moderado",
  "Fácil",
  "Fácil a Moderado"
};

String[] beneficios = {
  "Fortalece laços sociais e reduz a sensação de isolamento",
  "Desenvolve empatia e cria vínculos através das histórias",
  "Gera propósito, gratidão e bem-estar emocional duradouro",
  "Aumenta confiança, expressividade e criatividade",
  "Promove colaboração, partilha e prazer coletivo",
  "Melhora saúde física, trabalho em equipe e autoestima"
};

String[] custos = {
  "Baixo (jogos próprios ou alugados)",
  "Gratuito (biblioteca ou digital)",
  "Gratuito",
  "Baixo (companhias amadoras locais)",
  "Baixo a Moderado ",
  "Gratuito a Baixo"
};

void setup_hobbies_sociais() {
  Retl   = (int)(width  * 0.22);
  RetA   = (int)(height * 0.58);
  espaco = (int)(width  * 0.03);
  totalW = Retl * 3 + espaco * 2;
  startX = (width - totalW) / 2;
  startY = (int)(height * 0.25);

  setaW    = width  * 0.035;
  setaH    = height * 0.06;
  setaEsqX = startX - setaW - (int)(width * 0.015);
  setaDirX = startX + totalW + (int)(width * 0.015);
  setaY    = startY + RetA / 2 - setaH / 2;

  titulo_hobbie_social = loadImage("titulo_hobbie_social.png");
  fundo_hobbie_social  = loadImage("fundo_hobbie_social.png");
  imgJogo              = loadImage("jogo.png");
  imgLeitura2          = loadImage("leitura2.png");
  imgVoluntario        = loadImage("voluntario.png");
  imgTeatro_em_grupo   = loadImage("teatro_em_grupo.png");
  imgCulinaria_social  = loadImage("culinaria_social.jpg.jpeg");
  imgEsportes_em_grupo = loadImage("esportes_em_grupo.png");
}

void drawHobbiesSociais() {
  image(fundo_hobbie_social, 0, 0, width, height);
  cursorMao = false;

  textFont(fonte);
  drawMenu(); // ← corrigido: usa o menu padrão do projeto

  float tituloW = width * 0.27;
  float tituloH = titulo_hobbie_social.height * (tituloW / titulo_hobbie_social.width);
  imageMode(CENTER);
  image(titulo_hobbie_social, width / 2, height * 0.18, tituloW, tituloH);
  imageMode(CORNER);

  int inicio = paginaAtual * cardsPorPagina;
  int fim    = min(inicio + cardsPorPagina, totalHobbies);

  for (int i = inicio; i < fim; i++) {
    int col = i - inicio;
    int cx  = startX + col * (Retl + espaco);
    boolean emCima = mouseX > cx && mouseX < cx + Retl &&
                     mouseY > startY && mouseY < startY + RetA;
    scaleTarget[i] = emCima ? 1.03 : 1.0;
    scaleAtual[i]  = lerp(scaleAtual[i], scaleTarget[i], 0.12);
  }

  for (int i = inicio; i < fim; i++) {
    int col = i - inicio;
    int cx  = startX + col * (Retl + espaco);
    desenharCard(cx, startY, nomesHobbies[i], textos[i],
                 dificuldades[i], beneficios[i], custos[i],
                 Retl, RetA, i + 1, scaleAtual[i]);
  }

  desenharSeta(setaEsqX, setaY, setaW, setaH, true,  paginaAtual > 0);
  desenharSeta(setaDirX, setaY, setaW, setaH, false, (paginaAtual + 1) * cardsPorPagina < totalHobbies);

  int totalPaginas = ceil(float(totalHobbies) / cardsPorPagina);
  float dotR      = width * 0.008;
  float dotEsp    = dotR * 3;
  float dotTotalW = totalPaginas * dotR * 2 + (totalPaginas - 1) * (dotEsp - dotR * 2);
  float dotX0     = (width - dotTotalW) / 2;
  float dotY      = startY + RetA + height * 0.04;
  noStroke();
  for (int p = 0; p < totalPaginas; p++) {
    float dx = dotX0 + p * dotEsp;
    if (p == paginaAtual) fill(#7B2FBE); // roxo
    else                  fill(255, 255, 255, 100);
    ellipse(dx, dotY, dotR * 2, dotR * 2);
  }

  if (cursorMao) cursor(HAND);
  else           cursor(ARROW);
}

void desenharCard(int x, int y, String tituloCard, String descricao,
                  String dificuldade, String beneficio, String custo,
                  int rl, int ra, int id, float escala) {

  boolean emCima    = mouseX > x && mouseX < x + rl &&
                      mouseY > y && mouseY < y + ra;
  boolean selecionado = (imagemSelecionada == id);
  if (emCima) cursorMao = true;

  int cx  = x + rl / 2;
  int cy  = y + ra / 2;
  int rlS = (int)(rl * escala);
  int raS = (int)(ra * escala);
  int xS  = cx - rlS / 2;
  int yS  = cy - raS / 2;

if (selecionado) {

    int pop = int(width * 0.006);

    fill(0, 0, 0, 90);
    noStroke();
    rect(xS - pop + 5, yS - pop + 5,
         rlS + pop * 2, raS + pop * 2, 20);

    fill(255);
    rect(xS - pop, yS - pop,
         rlS + pop * 2, raS + pop * 2, 20);

    PImage imgCard = getImageById(id);
    if (imgCard != null)
        image(imgCard, xS, yS, rlS, raS);

    // Overlay inferior
    float overlayH = raS * 0.42;
    float overlayY = yS + raS - overlayH;

    fill(0, 10, 40, 215);
    noStroke();
    rect(xS, overlayY, rlS, overlayH, 0, 0, 16, 16);

    stroke(140, 80, 255, 180);
    strokeWeight(1);
    line(xS + rlS * 0.04,
         overlayY + overlayH * 0.03,
         xS + rlS * 0.96,
         overlayY + overlayH * 0.03);
    noStroke();

    //--------------------------------------------------
    // Layout proporcional
    //--------------------------------------------------

    float margemX = rlS * 0.06;
    float margemY = overlayH * 0.10;

    float px = xS + margemX;
    float py = overlayY + margemY;

    float larguraTexto = rlS - margemX * 2;

    float tituloSize = overlayH * 0.11;
    float valorSize  = overlayH * 0.09;

    float blocoGap = overlayH * 0.05;
    float linhaGap = overlayH * 0.03;

    textAlign(LEFT, TOP);
    textFont(fonte);

    // DIFICULDADE
    fill(255, 220, 100);
    textSize(tituloSize);
    text("Dificuldade:", px, py);

    py += tituloSize + linhaGap;

    fill(255);
    textSize(valorSize);
    text(dificuldade, px, py, larguraTexto, overlayH);

    py += valorSize + blocoGap;

    // CUSTO
    fill(100, 255, 200);
    textSize(tituloSize);
    text("Custo:", px, py);

    py += tituloSize + linhaGap;

    fill(255);
    textSize(valorSize);
    text(custo, px, py, larguraTexto, overlayH);

    py += valorSize + blocoGap;

    // BENEFÍCIO
    fill(100, 220, 255);
    textSize(tituloSize);
    text("Benefício:", px, py);

    py += tituloSize + linhaGap;

    fill(255);
    textSize(valorSize);
    text(beneficio, px, py, larguraTexto, overlayH);

    return;
}

  fill(0, 0, 0, 60); noStroke();
  rect(xS + 4, yS + 4, rlS, raS, 16);
  fill(emCima ? color(80, 0, 160, 220) : color(0, 20, 60, 165)); // roxo no hover
  rect(xS, yS, rlS, raS, 16);

  if (emCima) {
    stroke(140, 80, 255, 200); strokeWeight(2); noFill(); // borda roxa
    rect(xS, yS, rlS, raS, 16); noStroke();
  }

  textFont(fonte);
  fill(255); textSize(height * 0.034); textAlign(CENTER);
  text(tituloCard, xS + rlS / 2, yS + raS * 0.12);

  stroke(140, 80, 255, 150); strokeWeight(1); // linha roxa
  line(xS + rlS * 0.15, yS + raS * 0.19, xS + rlS * 0.85, yS + raS * 0.19);
  noStroke();

  fill(225, 225, 255); textSize(height * 0.025); textAlign(LEFT);
  text(descricao, xS + rlS * 0.06, yS + raS * 0.25, rlS * 0.88, raS * 0.60);

  fill(255, 255, 255, 120); textSize(height * 0.018); textAlign(CENTER);
  text("clique para mais detalhes", xS + rlS / 2, yS + raS * 0.92);

  textAlign(LEFT, TOP);
}

void desenharSeta(float x, float y, float w, float h,
                  boolean esquerda, boolean ativa) {
  boolean hover = mouseX > x && mouseX < x + w &&
                  mouseY > y && mouseY < y + h;
  if (hover && ativa) cursorMao = true;

  if (ativa) fill(hover ? color(120, 40, 220) : color(255, 255, 255, 60)); // roxo no hover
  else       fill(255, 255, 255, 20);
  noStroke();
  rect(x, y, w, h, 8);

  if (ativa) fill(hover ? color(255) : color(255));
  else       fill(255, 255, 255, 40);
  textFont(fonte);
  textSize(h * 0.55);
  textAlign(CENTER, CENTER);
  text(esquerda ? "<" : ">", x + w / 2, y + h / 2);
  textAlign(LEFT, TOP);
}

PImage getImageById(int id) {
  if (id == 1) return imgJogo;
  if (id == 2) return imgLeitura2;
  if (id == 3) return imgVoluntario;
  if (id == 4) return imgTeatro_em_grupo;
  if (id == 5) return imgCulinaria_social;
  if (id == 6) return imgEsportes_em_grupo;
  return null;
}

void mousePressed_hobbies_sociais() {
  int inicio = paginaAtual * cardsPorPagina;
  int fim    = min(inicio + cardsPorPagina, totalHobbies);

  if (mouseX > setaEsqX && mouseX < setaEsqX + setaW &&
      mouseY > setaY    && mouseY < setaY    + setaH) {
    if (paginaAtual > 0) { paginaAtual--; imagemSelecionada = 0; }
    return;
  }
  if (mouseX > setaDirX && mouseX < setaDirX + setaW &&
      mouseY > setaY    && mouseY < setaY    + setaH) {
    if ((paginaAtual + 1) * cardsPorPagina < totalHobbies) { paginaAtual++; imagemSelecionada = 0; }
    return;
  }

  for (int i = inicio; i < fim; i++) {
    int col = i - inicio;
    int cx  = startX + col * (Retl + espaco);
    if (mouseX > cx && mouseX < cx + Retl &&
        mouseY > startY && mouseY < startY + RetA) {
      imagemSelecionada = (imagemSelecionada == i + 1) ? 0 : i + 1;
      return;
    }
  }
}
