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

SoundFile winMusic;
boolean isWinMusicPlaying = false;

SoundFile molotovSmash, fireCrackle;
boolean isFireCracklePlaying = false;

boolean isGameActive = true, didPlayerWin = false;
float totalBandMembersOnFire = 0;

SoundFile dudeVictoryLine1, dudeVictoryLine2, dudeVictoryLine3,
dudeVictoryLine4, dudeDeathLine;
float dudeVoiceChoice, dudeVoiceTimer = 0;
boolean didDudeSayStuff = false;

String winMessage = "The Band has been cleansed! Press R to play again...",
  loseMessage = "The Band escaped town! Press R to try again...";

void setup () {
  size (400, 400);
  frameRate(60);
  rectMode(CENTER);
  ellipseMode(CENTER);
  textAlign(CENTER);
  textSize(24);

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
  winMusic = new SoundFile (this, "2-12 Results.mp3");
  molotovSmash = new SoundFile (this, "MolotovCocktail2-Smash01.mp3");
  fireCrackle = new SoundFile (this, "MolotovCocktail-FireCrackle04.mp3");
  dudeVictoryLine1 = new SoundFile (this, "Dude-Perfect-Perfect1.mp3");
  dudeVictoryLine2 = new SoundFile (this, "Dude-A-Impressed2.mp3");
  dudeVictoryLine3 = new SoundFile (this, "Dude-A-HowItsDone1.mp3");
  dudeVictoryLine4 = new SoundFile (this, "Dude-RegretNothing02.mp3");
  dudeDeathLine = new SoundFile (this, "Dude-DeathGroan03.mp3");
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
  checkIfGameOver ();
  makeBackground ();

  for (int Loop = 0; Loop < molotovs.size(); Loop++) {
    Molotov temp = molotovs.get(Loop);
    temp.display();
  }

  makeDude ();

  for (int Loop = 0; Loop < entireBand.length; Loop++) {
    entireBand[Loop].display();
  }

  if (isGameActive == true) {
    checkHitboxes ();

    for (int Loop = 0; Loop < entireBand.length; Loop++) {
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

  //If game over and player win
  if (isGameActive == false && didPlayerWin == true) {
    fill (0, 0, 0, 75);
    rect (200, 200, 400, 400);
    fill (0);
    text (winMessage, 200, 400, 350, 150);
    dudeVoiceTimer += 1;
    if (isWinMusicPlaying == false) {
      winMusic.play();
      isWinMusicPlaying = true;
      dudeVoiceChoice = random (0,4);
    }
    dudeVoiceTimer += 1;
    if (dudeVoiceTimer == 120 && didDudeSayStuff == false) {
      if (dudeVoiceChoice > 0 && dudeVoiceChoice < 1) {
        dudeVictoryLine1.play();
      }
      if (dudeVoiceChoice > 1 && dudeVoiceChoice < 2) {
        dudeVictoryLine2.play();
      }
      if (dudeVoiceChoice > 2 && dudeVoiceChoice < 3) {
        dudeVictoryLine3.play();
      }
      if (dudeVoiceChoice > 3 && dudeVoiceChoice < 4) {
        dudeVictoryLine4.play();
      }
        dudeVoiceTimer = 0;
        didDudeSayStuff = true;
      }
  }

  //If game over and player loses
  if (isGameActive == false && didPlayerWin == false) {
    fill (255, 0, 0, 125);
    rect (200, 200, 400, 400);
    fill(255);
    text (loseMessage, 200, 400, 300, 150);
    dudeVoiceTimer += 1;
    if (dudeVoiceTimer == 20 && didDudeSayStuff == false) {
      dudeDeathLine.play();
      dudeVoiceTimer = 0;
      didDudeSayStuff = true;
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

void checkIfGameOver () {
  for (int Loop = 0; Loop < entireBand.length; Loop++) {
    if (entireBand[Loop].pos.x > 355 &&
      entireBand[Loop].isOnFire == false) {
      didPlayerWin = false;
      isGameActive = false;
      bandMusic.stop();
      screamsOfDeath.stop();
      fireCrackle.stop();
      isScreamsOfDeathPlaying = false;
    }
    if (entireBand[Loop].isOnFire == true) {
      totalBandMembersOnFire += 1;
      if (totalBandMembersOnFire == 50) {

        didPlayerWin = true;
        isGameActive = false;
        screamsOfDeath.stop();
        fireCrackle.stop();
        isScreamsOfDeathPlaying = false;
      }
    } else {
      totalBandMembersOnFire = 0;
    }
  }
}

void resetThings () {
  float addX = 0, addY = 0;
  int totalBandMembersAdded = 0;

  //Resets entire band pos
  for (int Loop = 0; Loop < 5; Loop++) {
    for (int Loop2 = 0; Loop2 < 10; Loop2++) {
      entireBand [totalBandMembersAdded] = new BandMember(80 + addX, 120 + addY);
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

  //Turns off screams, turns back on band tunes, and turns off win music
  bandMusic.stop();
  isBandMusicPlaying = true;
  screamsOfDeath.stop();
  isScreamsOfDeathPlaying = false;
  winMusic.stop();
  isWinMusicPlaying = false;
  fireCrackle.stop();
  isFireCracklePlaying = false;
  didDudeSayStuff = false;
  dudeVoiceTimer = 0;
}

void mousePressed () {
  if (isGameActive == true) {
    molotovs.add(new Molotov());
    molotovSmash.play();
    if (isFireCracklePlaying == false) {
      fireCrackle.loop();
      isFireCracklePlaying = true;
    }
  }
}

void keyPressed () {

  if (key == 'r' && isGameActive == false ||
    key == 'R' && isGameActive == false) {
    resetThings();
    isGameActive = true;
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
