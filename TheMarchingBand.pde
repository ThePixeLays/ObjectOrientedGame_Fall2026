/*
Programming 1
 Object Oriented Game: The Marching Band
 Nathan Khuu
 */

void setup () {
  size (400, 400);
  frameRate(60);
  rectMode(CENTER);
}

void draw () {
  background(255);
  makeBackground ();
  makeDude ();
}

void makeBackground () {
  strokeWeight(12);
  stroke(0);

  //Horizontal road lines
  line (0, 100, 400, 100);
  line (0, 300, 400, 300);

  //Vertical road line
  line (340, 100, 340, 300);
}

void makeDude () {
  strokeWeight(4);
  stroke(0);
  fill(255);

  //trench coat
  ellipse (300, 200, 38, 53);
  //Head
  ellipse (290, 200, 35, 40);
  //Shades
  strokeWeight(4);
  ellipse (278, 193, 8, 12);
  ellipse (278, 207, 8, 12);
  //ellipse ();
}
