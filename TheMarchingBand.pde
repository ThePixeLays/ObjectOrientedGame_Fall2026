/*
Programming 1
 Object Oriented Game: The Marching Band
 Nathan Khuu
 */

BandMember [] entireBand = new BandMember [50];
ArrayList <Molotov> molotovs = new ArrayList <Molotov>();
import processing.sound.*;

SoundFile bandMusic;
boolean isBandMusicPlaying = true;

SoundFile screamsOfDeath;
boolean isScreamsOfDeathPlaying = false;

boolean isGameActive = true, didPlayerWin = false;

void setup () {
  size (400, 400);
  frameRate(60);
  rectMode(CENTER);
  ellipseMode(CENTER);

  float addX = 0, addY = 0;
  int totalBandMembersAdded = 0;
  //First loop for Y, second Loop for X
  for (int Loop = 0; Loop < 5; Loop++) {
    for (int Loop2 = 0; Loop2 < 10; Loop2++) {
      entireBand [totalBandMembersAdded] = new BandMember(80 + addX, 120 + addY);
      totalBandMembersAdded += 1;
      addX -= 35;
    }
    addY += 40;
    addX = 0;
  }

  bandMusic = new SoundFile (this, "1-07. Stars And Stripes.mp3");
  screamsOfDeath = new SoundFile
    (this, "freesound_community-crowdpanic-6442.mp3");
}

void draw () {
  if (isBandMusicPlaying == true && !bandMusic.isPlaying()) {
    bandMusic.play();
    isBandMusicPlaying = false;
  }


  //If you want to destroy your speakers remove the second conditon here :)
  if (isScreamsOfDeathPlaying == true && !screamsOfDeath.isPlaying()) {
    screamsOfDeath.play();
    isScreamsOfDeathPlaying = false;
  }


  background(255);
  makeBackground ();
  checkHitboxes ();

  for (int Loop = 0; Loop < molotovs.size(); Loop++) {
    Molotov temp = molotovs.get(Loop);
    temp.display();
  }


  makeDude ();

  for (int Loop = 0; Loop < entireBand.length; Loop++) {
    entireBand[Loop].display();
    if (frameCount % 5 == 0) {
      entireBand[Loop].move();
    }

    if ((entireBand[Loop].isOnFire == true) && (entireBand[Loop].moveHasBeenRandomized == false)) {
      entireBand[Loop].randomizeMove();
      entireBand[Loop].moveHasBeenRandomized = true;
    }

    if (entireBand[Loop].isOnFire == true) {
      if (frameCount % 10 == 0) {
        entireBand[Loop].addAccel();
      }
    }
  }

  makeMouseCursor ();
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

void makeMouseCursor () {
  fill (255);
  stroke(0);
  strokeWeight(2);

  rect (mouseX, mouseY - 15, 7, 15);
  rect (mouseX, mouseY + 15, 7, 15);
  rect (mouseX - 15, mouseY, 15, 7);
  rect (mouseX + 15, mouseY, 15, 7);
}

void checkHitboxes () {
  for (int Loop = 0; Loop < entireBand.length; Loop++) {
    for (int Loop2 = molotovs.size() - 1; Loop2 >= 0; Loop2--) {
      Molotov temp = molotovs.get(Loop2);
      if (dist (entireBand[Loop].pos.x, entireBand[Loop].pos.y, temp.pos.x, temp.pos.y) <=
        entireBand[Loop].radius + temp.radius - 10) {
        entireBand[Loop].isOnFire = true;
        bandMusic.stop();
        isScreamsOfDeathPlaying = true;
      }
    }
  }
}

void resetThings () {
  //Resets movement Pvectors of each member
  for (int Loop = 0; Loop < entireBand.length; Loop++) {
    entireBand[Loop].resetSpeed();
  }
  float addX = 0, addY = 0;
  int totalBandMembersAdded = 0;

  //Resets emtire band pos
  for (int Loop = 0; Loop < 5; Loop++) {
    for (int Loop2 = 0; Loop2 < 10; Loop2++) {
      entireBand [totalBandMembersAdded] = new BandMember(20 + addX, 120 + addY);
      totalBandMembersAdded += 1;
      addX -= 35;
    }
    addY += 40;
    addX = 0;
  }
  
  //Removes all fires on screen
  for (int Loop = molotovs.size() - 1; Loop >= 0; Loop--) {
    molotovs.remove(Loop);
  }
  
  //Turns off screams and turns back on band tunes
  bandMusic.stop();
  isBandMusicPlaying = true;
  screamsOfDeath.stop();
  isScreamsOfDeathPlaying = false;
}

void mousePressed () {
  molotovs.add(new Molotov());
}

void keyPressed () {
  
  if (key == 'r' && isGameActive == false ||
  key == 'R' && isGameActive == false) {
    resetThings();
  }
  
  //////////////////////////////////////////////////////////////////
  //Everything below here was used to test reset functionality of
  //each challenge element
  /*
  if (key == ' ') {
    for (int Loop = 0; Loop < entireBand.length; Loop++) {
      entireBand[Loop].resetSpeed();
    }
    float addX = 0, addY = 0;
    int totalBandMembersAdded = 0;

    //Resets emtire band pos
    for (int Loop = 0; Loop < 5; Loop++) {
      for (int Loop2 = 0; Loop2 < 10; Loop2++) {
        entireBand [totalBandMembersAdded] = new BandMember(20 + addX, 120 + addY);
        totalBandMembersAdded += 1;
        addX -= 35;
      }
      addY += 40;
      addX = 0;
    }
  }

  if (key == 'f') {
    for (int Loop = 0; Loop < entireBand.length; Loop++) {
      entireBand[Loop].isOnFire = !entireBand[Loop].isOnFire;
    }
  }

  if (key == 'r') {
    for (int Loop = molotovs.size() - 1; Loop >= 0; Loop--) {
      molotovs.remove(Loop);
    }
  }

  if (key == 'm') {
    bandMusic.stop();
    isBandMusicPlaying = true;
    screamsOfDeath.stop();
    isScreamsOfDeathPlaying = false;
  }
  
  if (key == 'g') {
    resetThings();
  }
  */
}
