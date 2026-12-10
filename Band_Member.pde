class BandMember {

  PVector pos, velo, accel;
  boolean isOnFire, moveHasBeenRandomized;
  float radius;

  BandMember (float tempX, float tempY) {
    pos = new PVector (tempX, tempY);
    velo = new PVector (1.75, 0);
    accel = new PVector (random (-0.2, 0.2), random (-0.2, 0.2));
    radius = 11;

    isOnFire = false;
    moveHasBeenRandomized = false;
  }

  void display () {
    if (isOnFire) {
      fill (255, 0, 0);
    } else {
      fill(0, 0, 255);
    }
    noStroke();
    ellipse (pos.x, pos.y, radius*2, radius*2);
  }

  void move () {
    pos.add(velo);
  }

  void addAccel () {
    velo.add(accel);
    //Should only add accel when on fire
  }

  void randomizeMove () {
    velo.x = random (-2, 2);
    velo.y = random (-2, 2);
  }

  void resetSpeed () {
    velo.x = 1;
    velo.y = 0;
    accel.x = random (-0.2, 0.2);
    accel.y = random (-0.2, 0.2);
    isOnFire = false;
  }
}
