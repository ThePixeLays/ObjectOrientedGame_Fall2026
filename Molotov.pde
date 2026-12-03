class Molotov {
  
  PVector pos;
  float radius;
  
  Molotov () {
    pos = new PVector (mouseX, mouseY);
    radius = 20;
  }
  
  void display () {
    fill (255, 0, 0, 30);
    ellipse (pos.x, pos.y, radius*2, radius*2);
  }
  
  
}
