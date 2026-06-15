
PImage fundo;
PImage titulo;
//hobbies
PImage pintura, cozinhar, leitura, tenis, plantas, piano;
//bordas
PImage bordaPapelCima, bordaPapelBaixo;
//decoração
PImage shark, barco, flor, barquinho, asteristic, borboleta, adesivo, adesivo2;
PImage star1, star2, star3, star4, star5;

//Zoom Hobbies
float[] zoomW = new float[6];
float[] zoomH = new float[6];

float[] baseWH; // larguras base
float[] baseHH; 

float[] baseXH;
float[] baseYH;

float zoomEscala = 1.15; // 15% maior ao passar o mouse
float zoomVel    = 0.9; // velocidade da transição


void setupIntroducao() {
  fundo  = loadImage("fundo_introducao.png");
  titulo = loadImage("image-removebg-preview.png");

  pintura  = loadImage("pintura.png");
  cozinhar = loadImage("cozinhar.png");
  leitura  = loadImage("leitura_introducao.png");
  tenis    = loadImage("tenis.png");
  plantas  = loadImage("plantas.png");
  piano    = loadImage("piano.png");

  bordaPapelCima  = loadImage("bordaPapel.png");
  bordaPapelBaixo = loadImage("papelBordaBaixo.png");

  shark      = loadImage("shark.png");
  barco      = loadImage("barco.png");
  barquinho  = loadImage("barquinho.png");
  adesivo    = loadImage("adesivo.png");
  adesivo2   = loadImage("adesivo2.png");
  flor       = loadImage("flor.png");
  borboleta  = loadImage("borboleta.png");
  asteristic = loadImage("asteristic.png");

  star1 = loadImage("estrela.png");
  star2 = loadImage("estrela.png");
  star3 = loadImage("estrela.png");
  star4 = loadImage("estrela.png");
  star5 = loadImage("estrela.png");
  
  baseXH = new float[]{ width*0.021, width*0.302, width*0.173, width*0.021, width*0.173, width*0.313 };
  baseYH = new float[]{ height*0.231, height*0.185, height*0.185, height*0.426, height*0.426, height*0.426 };
  baseWH = new float[]{ width*0.188, width*0.208, width*0.188, width*0.188, width*0.208, width*0.208 };
  baseHH = new float[]{ height*0.296, height*0.333, height*0.278, height*0.296, height*0.278, height*0.278 };

   for (int i = 0; i < 6; i++) {
    zoomW[i] = baseWH[i];
    zoomH[i] = baseHH[i];
  }
}

void drawHobbieZoom(PImage img, int idx) {
  float x = baseXH[idx];
  float y = baseYH[idx];
  float bw = baseWH[idx];
  float bh = baseHH[idx];

  boolean hover = mouseX > x && mouseX < x + zoomW[idx] &&
                  mouseY > y && mouseY < y + zoomH[idx];


  float targetW = hover ? bw * zoomEscala : bw;
  float targetH = hover ? bh * zoomEscala : bh;


  zoomW[idx] = lerp(zoomW[idx], targetW, zoomVel);
  zoomH[idx] = lerp(zoomH[idx], targetH, zoomVel);

  float drawX = x + (bw - zoomW[idx]) / 2;
  float drawY = y + (bh - zoomH[idx]) / 2;

  image(img, drawX, drawY, zoomW[idx], zoomH[idx]);
}

void drawIntroducao() {
  float osc = sin(frameCount * 0.20) * (height * 0.009); 

  image(fundo, 0, 0, width, height);
  image(titulo, 0, height * -0.056, width * 0.521, height * 0.370);

  // hobbies
  drawHobbieZoom(pintura,  0);
  drawHobbieZoom(cozinhar, 1);
  drawHobbieZoom(tenis,    2);
  drawHobbieZoom(plantas,  3);
  drawHobbieZoom(leitura,  4);
  drawHobbieZoom(piano,    5);

  // bordas
  image(bordaPapelCima,  width*0.547, height*-0.139, width*0.521, height*0.370);
  image(bordaPapelBaixo, width*-0.073, height*0.780, width*0.521, height*0.370);

  // decorações
  image(borboleta, width*0.448, height*0.741, width*0.208, height*0.278 + osc);
  image(shark,     width*0.781, height*0.546, width*0.313, height*0.463 + osc);
  image(barco,     width*0.260, height*0.741, width*0.104, height*0.231 + osc);
  image(flor,      width*0.349, height*0.769, width*0.156, height*0.278 + osc);
  image(barquinho, width*0.833, height*-0.032, width*0.156, height*0.241 + osc);
  image(asteristic, 0,          height*0.759, width*0.156, height*0.241 + osc);
  image(adesivo,   width*0.651, height*0.741, width*0.156, height*0.213 + osc);
  image(adesivo2,  width*0.651, height*0.824, width*0.156, height*0.185 + osc);

  // estrelas
  image(star1, width*0.104, height*-0.074, width*0.104, height*0.185 + osc);
  image(star2, width*0.177, height*-0.009, width*0.052, height*0.093  + osc);
  image(star3, width*0.677, height*0.694,  width*0.052, height*0.093  + osc);
  image(star3, width*0.104, height*0.722,  width*0.052, height*0.093  + osc);
  image(star3, width*0.156, height*0.694,  width*0.104, height*0.185  + osc);

  fill(#0B0E27);
  textFont(fonte);
  textSize(int(width * 0.016));
  text("Hobbies ajudam a ficar longe das telas porque ocupam o tempo de forma saudável e prazerosa. Muitas vezes, as pessoas passam horas no celular, computador ou televisão por falta de opções de lazer. Quando alguém pratica um hobby, como desenhar, cozinhar, ler, tocar um instrumento, praticar esportes ou cuidar de plantas, a mente se distrai de maneira positiva e produtiva.",
    width*0.516, height*0.231, width*0.479, height*0.546);
  text("Além disso, os hobbies estimulam a criatividade, melhoram a concentração e reduzem o estresse. Diferente das telas, que podem causar cansaço visual e excesso de informações, atividades manuais ou ao ar livre proporcionam mais equilíbrio e bem-estar. Outro ponto importante é que alguns hobbies incentivam a socialização, como esportes em grupo ou aulas presenciais, fortalecendo amizades e relações pessoais.",
    width*0.516, height*0.444, width*0.479, height*0.546);

  // menu
  textFont(fonte);
  drawMenu();

}
