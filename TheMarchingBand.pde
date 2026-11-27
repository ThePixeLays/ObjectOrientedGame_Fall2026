/*
Programming 1
 Object Oriented Game: The Marching Band
 Nathan Khuu
 */

BandMember firstOne;

void setup () {
  size (400, 400);
  frameRate(60);
  rectMode(CENTER);

  firstOne = new BandMember (100, 200);
}

void draw () {
  background(255);
  makeBackground ();
  makeDude ();

  firstOne.display();
  if (frameCount % 5 == 0) {
    firstOne.move();
  }


  if ((firstOne.isOnFire == true) && (firstOne.moveHasBeenRandomized == false)) {
    firstOne.randomizeMove();
    firstOne.moveHasBeenRandomized = true;
  }

  if (firstOne.isOnFire == true) {
    if (frameCount % 10 == 0) {
      firstOne.addAccel();
    }
  }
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
  ellipse (300, 200, 33, 48);
  //Head
  ellipse (290, 200, 30, 35);
  //Shades
  strokeWeight(4);
  fill(0);
  ellipse (280, 193, 3, 10);
  ellipse (280, 207, 3, 10);
}

void mousePressed () {
  firstOne.isOnFire = !firstOne.isOnFire;
}
