/*
Programming 1
 Object Oriented Game: The Marching Band
 Nathan Khuu
 */

void setup () {
  size (400, 400);
  frameRate(60);
}

void draw () {
  background(255);
  makeBackground ();
}

void makeBackground () {
  strokeWeight(12);
  stroke(0);
  
  //Horizontal road lines
  line (0, 100, 400, 100);
  line (0, 300, 400, 300);
  
  //Vertical road line
  line (340,100,340,300);
}
