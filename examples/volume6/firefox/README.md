---
permalink: /examples/volume6/firefox/
title: Firefox (1982) | Minimalist Movie Poster
description: Minimalist Movie Poster generated using Java and Processing.
---

# Firefox (1982)

Action, Adventure, Thriller

## Plot
A retired air force pilot is sent into the Soviet Union on a mission to steal a prototype jet fighter that can be partially controlled by neuralink.

[details](https://www.imdb.com/title/tt0083943/)

## Movie Poster
<img src="firefox.png"  width="360px" title="Firefox">


## The code
```java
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

```

> MdPC - a collection of minimalist movie posters
> by Daniele Olmisani
> Please, see [LICENSE](../../../LICENSE) file
