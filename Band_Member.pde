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
    //If on fire make member red, if not make blue
    if (isOnFire) {
      fill (255, 0, 0);
    } else {
      fill(0, 0, 255);
    }
    noStroke();
    ellipse (pos.x, pos.y, radius*2, radius*2);
  }

  void move () {
    //This is always added as long as game is active
    pos.add(velo);
  }

  void addAccel () {
    //This is only added whenever the member is on fire
    //The check happens in main tab
    velo.add(accel);
  }

  void randomizeMove () {
    //This makes the member run like crazy whenever on fire
    velo.x = random (-2, 2);
    velo.y = random (-2, 2);
  }

  void resetSpeed () {
    //This makes the band member walk at its default speed
    //Also makes not on fire
    velo.x = 1;
    velo.y = 0;
    accel.x = random (-0.2, 0.2);
    accel.y = random (-0.2, 0.2);
    isOnFire = false;
  }
}
