
PGraphics maskImg;
PImage img;
PImage img1;
PImage img2;
PFont fonte;
int value = 0;
int pagina = 0;

float[] menuHover = new float[6];      // controla animação suave de cada item
float menuBarAlpha = 0;                // fade in da barra
int[][] menuCores = {
  {220, 80,  80},   // Home       — vermelho
  {220, 140, 50},   // Introdução — laranja
  {180, 200, 50},   // Pesquisa   — verde amarelado
  {60,  180, 180},  // Sociais    — ciano
  {80,  120, 220},  // Manuais    — azul
  {160, 80,  220}   // Físicos    — roxo
};
//Zoom
float baseX, baseY, baseW, baseH;
float img1X, img1Y, img1W, img1H;
float targetW1, targetH1;

//ZOOM 2
float base2X, base2Y, base2W, base2H;
float img2X, img2Y, img2W, img2H;
float targetW2, targetH2;

float zoomFactor = 1.2;
float moveOffset;

float rectX, rectY, rectW, rectH;


void setup() {
  fullScreen();
  surface.setResizable(true);

  fonte = loadFont("Cambria-48.vlw");
  textFont(fonte);

  // imagens da Tela Início
  img  = loadImage("maybe peace.jpg");
   img.resize(300, 200);

  int raio = 30;

  maskImg = createGraphics(img.width, img.height);
  maskImg.beginDraw();
  maskImg.background(0);
  maskImg.fill(255);
  maskImg.noStroke();
  maskImg.rect(0, 0, img.width, img.height, raio);
  maskImg.endDraw();
   img.mask(maskImg);
  img1 = loadImage("comput.png");
  img2 = loadImage("brain.png");

 
 // =====================
// CONFIGURAÇÃO IMG1
// =====================
baseX      = width  * 0.030;
baseY      = height * 0.640;
baseW      = width  * 0.200;
baseH      = height * 0.310;

img1X = baseX;
img1Y = baseY;
img1W = baseW;
img1H = baseH;

targetW1 = baseW;
targetH1 = baseH;

// =====================
// CONFIGURAÇÃO IMG2
// =====================
base2X      = width  * 0.820;
base2Y      = height * 0.039;
base2W      = width  * 0.204;
base2H      = height * 0.270;

img2X = base2X;
img2Y = base2Y;
img2W = base2W;
img2H = base2H;

targetW2 = base2W;
targetH2 = base2H;

moveOffset = width * 0.005;

  rectX = width  * 0.196;
  rectY = height * 0.767;
  rectW = width  * 0.360;
  rectH = height * 0.050;

  // setups das outras abas
  setupIntroducao();
  setup_hobbies_sociais();
  setup_Grafico();
  setupHobbies_fisic();
  setup_Atvd_fisic();
}

void drawBotao(String texto, float x, float y, float w, float h) {
  boolean hover = mouseX > x && mouseX < x + w &&
                  mouseY > y && mouseY < y + h;
  fill(hover ? #FFD700 : #0B0E27);
  noStroke();
  rect(x, y, w, h, 10);
  fill(#FFFFFF);
  textAlign(CENTER, CENTER);
  textSize(int(width * 0.011));
  text(texto, x + w / 2, y + h / 2);
  textAlign(LEFT, TOP);
}

// Desenha o menu completo centralizado — chame em todas as telas
void drawMenuItem(String texto, float x, float y, int idx) {
  textFont(fonte);
  textSize(int(width * 0.018));

  float w = textWidth(texto);
  float h = textAscent() + textDescent();
  float pad = width * 0.012;

  boolean hover = mouseX > x - pad && mouseX < x + w + pad &&
                  mouseY > y - pad && mouseY < y + h + pad;

  // animação suave de hover
  menuHover[idx] = lerp(menuHover[idx], hover ? 1.0 : 0.0, 0.15);

  boolean ativa = (pagina == idx);

  int r = menuCores[idx][0];
  int g = menuCores[idx][1];
  int b = menuCores[idx][2];

  float escala = 1.0 + menuHover[idx] * 0.12;
  float bh = h + pad * 2;
  float bw = w + pad * 2;

  pushMatrix();
  translate(x + w/2, y + h/2);
  scale(escala);

  // pílula de fundo (página ativa ou hover)
  if (ativa || menuHover[idx] > 0.01) {
    float alpha = ativa ? 220 : menuHover[idx] * 180;
    fill(r, g, b, alpha);
    noStroke();
    rect(-bw/2, -bh/2, bw, bh, bh/2);
  }

  // sublinhado animado (só no hover, se não for ativa)
  if (!ativa) {
    float lineW = w * menuHover[idx];
    stroke(r, g, b);
    strokeWeight(2);
    line(-lineW/2, h/2 + 4, lineW/2, h/2 + 4);
    noStroke();
  }

  // texto
  if (ativa || menuHover[idx] > 0.3) {
    fill(255);
  } else {
    fill(40);
  }
  textAlign(CENTER, CENTER);
  text(texto, 0, 0);

  popMatrix();

  // clique
  if (hover && mousePressed) {
    if (texto.equals("Home"))       pagina = 0;
    if (texto.equals("Introdução")) pagina = 1;
    if (texto.equals("Pesquisa"))   pagina = 2;
    if (texto.equals("Sociais"))    pagina = 3;
    if (texto.equals("Manuais"))    pagina = 4;
    if (texto.equals("Físicos"))    pagina = 5;
  }
}
void drawMenu() {
  pushStyle();
  textFont(fonte);
  textSize(int(width * 0.018));

  String[] itens = { "Home", "Introdução", "Pesquisa", "Sociais", "Manuais", "Físicos" };
  float espMenu = width * 0.014;
  float pad = width * 0.012;

  // calcula largura total
  // calcula largura total
  float totalMenuW = 0;
  for (String item : itens) totalMenuW += textWidth(item);
  totalMenuW += espMenu * (itens.length - 1);
  float menuX = (width - totalMenuW) / 2;
  float menuY = height * 0.028;
  // barra de fundo com fade in
  menuBarAlpha = lerp(menuBarAlpha, 200, 0.05);
  fill(255, 255, 255, menuBarAlpha);
  noStroke();
  float barH = textAscent() + textDescent() + pad * 2;

  // desenha cada item
  for (int i = 0; i < itens.length; i++) {
    float w = textWidth(itens[i]);
    drawMenuItem(itens[i], menuX, menuY, i);
    menuX += w + pad * 2 + espMenu;
  }
  popStyle();
}

// Desenha o menu completo centralizado — chame em todas as telas

// -----------------------------------------------
// DRAW PRINCIPAL — roteamento
// -----------------------------------------------
void draw() {
  
  if      (pagina == 0) drawInicio();
  else if (pagina == 1) drawIntroducao();
  else if (pagina == 2) draw_Grafico();
  else if (pagina == 3) drawHobbiesSociais();
  else if (pagina == 4) draw_Hobbies_fisic();
  else if (pagina == 5) drawAtvdfisic();
  
  noStroke();
  
  fill(0, 0, 0, 20);
  ellipse(mouseX + 3, mouseY + 3, 30, 30);

  fill(0, 0, 0, 10);
  ellipse(mouseX + 3, mouseY + 3, 40, 40);

  fill(0, 0, 20);
  ellipse(mouseX, mouseY, 20, 20);

}


void drawInicio() {
  background(#f6f1eb);

  image(img,  width * 0.599, height * 0.111, width * 0.360, height * 0.848);
  

  // quadrado clicável
  noStroke();
  boolean hoverBotao =
  mouseX > rectX &&
  mouseX < rectX + rectW &&
  mouseY > rectY &&
  mouseY < rectY + rectH;

if (hoverBotao) {
  fill(#FFD700);
} else {
  fill(#0B0E27);
}

rect(rectX, rectY, rectW, rectH, 10);
  fill(#FFFFFF);
  textAlign(CENTER, CENTER);
  textSize(int(width * 0.018));

  text(
  "Ir para Pesquisa",
  rectX + rectW/2,
  rectY + rectH/2
);

textAlign(LEFT, TOP);

  // efeito zoom
  // ==========================================
// ZOOM IMG1
// ==========================================

boolean sobre1 =
  mouseX > img1X &&
  mouseX < img1X + img1W &&
  mouseY > img1Y &&
  mouseY < img1Y + img1H;

if (sobre1) {

  targetW1 = baseW * zoomFactor;
  targetH1 = baseH * zoomFactor;

  float dx =
    (mouseX - (baseX + baseW/2)) / 50.0;

  float dy =
    (mouseY - (baseY + baseH/2)) / 50.0;

  img1X =
    lerp(img1X,
    baseX - dx * moveOffset,
    0.1);

  img1Y =
    lerp(img1Y,
    baseY - dy * moveOffset,
    0.1);

} else {

  targetW1 = baseW;
  targetH1 = baseH;

  img1X = lerp(img1X, baseX, 0.3);
  img1Y = lerp(img1Y, baseY, 0.3);
}

img1W = lerp(img1W, targetW1, 0.1);
img1H = lerp(img1H, targetH1, 0.1);

image(img1, img1X, img1Y, img1W, img1H);


// ==========================================
// ZOOM IMG2
// ==========================================

boolean sobre2 =
  mouseX > img2X &&
  mouseX < img2X + img2W &&
  mouseY > img2Y &&
  mouseY < img2Y + img2H;

if (sobre2) {

  targetW2 = base2W * zoomFactor;
  targetH2 = base2H * zoomFactor;

  float dx2 =
    (mouseX - (base2X + base2W/2)) / 50.0;

  float dy2 =
    (mouseY - (base2Y + base2H/2)) / 50.0;

  img2X =
    lerp(img2X,
    base2X - dx2 * moveOffset,
    0.1);

  img2Y =
    lerp(img2Y,
    base2Y - dy2 * moveOffset,
    0.1);

} else {

  targetW2 = base2W;
  targetH2 = base2H;

  img2X = lerp(img2X, base2X, 0.3);
  img2Y = lerp(img2Y, base2Y, 0.3);
}

img2W = lerp(img2W, targetW2, 0.1);
img2H = lerp(img2H, targetH2, 0.1);

image(img2, img2X, img2Y, img2W, img2H);

  // títulos
  textFont(fonte);
  fill(#000000);
  textSize(int(width * 0.041));
  text("SAÚDE MENTAL:", width * 0.140, height * 0.220);

  textSize(int(width * 0.036));
  text("além da tela", width * 0.185, height * 0.290);

  // parágrafo
  textSize(int(width * 0.020));
  text("Progressivamente na última década, a tecnologia", width * 0.120, height * 0.378);
  text("expandiu e se desenvolveu , tornando-se parte",   width * 0.120, height * 0.415);
  text("intrínseca do cotidiano de toda a população.",    width * 0.120, height * 0.461);
  text("O site provem do desejo de expor os malefícios",  width * 0.120, height * 0.507);
  text("do uso prolongado das tecnologias e com isso,",   width * 0.120, height * 0.554);
  text("dar sugestões de atividades que auxiliem no",     width * 0.120, height * 0.600);
  text("controle do uso dos equipamentos eletrônicos.",   width * 0.120, height * 0.646);

  // menu
  drawMenu();

}

void mousePressed() {
  // botão Seguir → da Tela Início
  if (pagina == 0) {
    float bx = width * 0.781, by = height * 0.907;
    float bw = width * 0.146, bh = height * 0.051;
    if (mouseX > bx && mouseX < bx + bw && mouseY > by && mouseY < by + bh)
      pagina = 1;

    // quadrado clicável
       if (mouseX > rectX && mouseX < rectX + rectW &&
    mouseY > rectY && mouseY < rectY + rectH) {

  pagina = 2; // vai para Pesquisa
}
  }

  // botão ← Voltar da Introdução
  if (pagina == 1) {
    float bx = width * 0.016, by = height * 0.907;
    float bw = width * 0.104, bh = height * 0.051;
    if (mouseX > bx && mouseX < bx + bw && mouseY > by && mouseY < by + bh)
      pagina = 0;
  }

  // cliques da página Gráfico
  if (pagina == 2) mousePressedGrafico();

  // cliques dos Hobbies Sociais
  if (pagina == 3) {
    mousePressed_hobbies_sociais();
  }

  // cliques dos Hobbies Manuais
  if (pagina == 4) {
    mousePressed_hobbies_fisic();
    
  }
  if(pagina == 5){
    mousePressed_Atvd();
  }

  // cliques dos Hobbies Físicos (página 5 sem mousePressed específico)
}
