class BandMember {

  PVector pos, velo, accel;
  boolean isOnFire;

  BandMember (float tempX, float tempY) {
    pos = new PVector (tempX, tempY);
    velo = new PVector (1, 0);
    accel = new PVector (random (-0.3, 0.3), random (-0.3, 0.3));
    //Temp accel stuff

    isOnFire = false;
  }

  void display () {
    if (isOnFire) {
      fill (255, 0, 0);
    } else {
      fill(0, 0255);
    }
    noStroke();
    ellipse (pos.x, pos.y, 12, 12);
  }

  void move () {
    pos.add(velo);
  }

  void addAccel () {
    velo.add(accel);
    //Should only add accel when on fire
  }

  void randomizeMove () {
    if (isOnFire) {
      velo.x = random (-3, 3);
      velo.y = random (-3, 3);
    }
  }
}
