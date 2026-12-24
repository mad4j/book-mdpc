// Manuale di Programmazione Cinematografica
// Daniele Olmisani, 2026

// Firefox (1982)


final color PAPER = color(10, 9, 15);
final color INK = color(219, 38, 31);

final int R = 228;
final int FADE_TOP = -66;
final int FADE_BOTTOM = 17;


void setup() {
  size(480, 640);
  noLoop();
}


void draw() {
  background(PAPER);
  noStroke();

  translate(width/2, (height+R)/2);

  fill(INK);
  arc(0, 0, 2*R, 2*R, PI, TWO_PI);

  // the sun fades into the night
  for (int y=FADE_TOP; y<0; y++) {
    fill(PAPER, map(y, FADE_TOP, FADE_BOTTOM, 0, 255));
    rect(-R, y, 2*R, 1);
  }

  fill(PAPER);
  drawJet();

  save("firefox.png");
}


// MiG-31 seen head-on: wings, tail fins and fuselage
void drawJet() {
  beginShape();
    vertex(-R, 2);
    vertex(-R, -2);
    quadraticVertex(-144, -5, -71, -37);
    vertex(-145, -180);
    vertex(-57, -44);
    bezierVertex(-36, -61, -31, -96, 0, -96);
    bezierVertex(31, -96, 36, -61, 57, -44);
    vertex(145, -180);
    vertex(71, -37);
    quadraticVertex(144, -5, R, -2);
    vertex(R, 2);
  endShape(CLOSE);
}
