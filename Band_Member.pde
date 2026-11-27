class BandMember {

  PVector pos, velo, accel;

  BandMember (float tempX, float tempY) {
    pos = new PVector (tempX, tempY);
    velo = new PVector (1, 0);
    accel = new PVector (random (-3, 3), random (-3, 3));
    //Temp accel stuff
  }

  void display () {
    ellipse (pos.x, pos.y, 12, 12);
  }

  void move () {
    pos.add(velo);
  }

  void addAccel () {
    velo.add(accel);
    //Should only add accel when on fire
  }
}
