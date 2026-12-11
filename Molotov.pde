class Molotov {
  
  PVector pos;
  float radius;
  
  Molotov () {
    pos = new PVector (mouseX, mouseY);
    radius = 25;
  }
  
  void display () {
    fill (255, 0, 0, 30);
    noStroke();
    ellipse (pos.x, pos.y, radius*2, radius*2);
  }
  
  //Not much here huh?
  //Think of this as a static hitbox class in its simplicity
}
