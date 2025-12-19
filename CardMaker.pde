void setup(){
  PImage frontImg = loadImage("cardfront.png");
  PImage sideImg = loadImage("cardside.png");
  PImage insideImg = loadImage("cardinside.png");
  int wid = sideImg.width + insideImg.width;
  int hei = sideImg.height + frontImg.height;
  PImage exportImg = createImage(wid, hei, RGB);
  int hwid = wid / 2;
  int hhei = hei / 2;
  color whiteCol = color(255, 255, 255);
  for (int y = 0; y < hhei;y++){
   for (int x = hwid;x < wid;x++){
     exportImg.set(x, y, whiteCol);
   }
  }
  for (int y = 0;y < hhei;y++){
    for (int x = 0;x < hwid;x++){
      color samp = sideImg.get(x, y);
      exportImg.set(x, y + hhei, samp);
    }
  }
  for (int y = 0;y < hhei;y++){
    for (int x = 0;x < hwid;x++){
      color samp = insideImg.get(x, y);
      exportImg.set(x + hwid, y + hhei, samp);
    }
  }
  for (int y = 0;y < hhei;y++){
    for (int x = 0;x < hwid;x++){
      color samp = frontImg.get(x, y);
      exportImg.set(hwid - x, hhei - y, samp);
    }
  }
  exportImg.save("fincard.png");
}
