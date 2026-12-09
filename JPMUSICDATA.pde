musicData[] songs;
Ball[] balls;
boolean paused = false;
float ringSize=900;
float ringPulse=0;

import processing.sound.*;
SoundFile pauseSound;

void setup(){
  size(1000,950);
  pauseSound = new SoundFile(this,"pop_7e9Is8L.mp3");
  
  String[] strings = loadStrings("JPDATA.csv");
  songs = new musicData[strings.length - 1];
  
  for(int i=1; i<strings.length-1; i++){
   String[] line  = split(strings[i], ",");
    int num = Integer.parseInt(line[0]);
   String sn = line[1];
   String an = line[2];
   String g = line[3];
   String t = line[4];
   int bpm = Integer.parseInt(line[5]);
   int ry = Integer.parseInt(line[6]);
   String f = line[7];
 
 songs[i-1] = new musicData(num, sn, an, g, t, bpm, ry, f); 
  }
  
   balls= new Ball[songs.length];
  for(int i=0; i<songs.length; i++) {
    balls[i] = new Ball(songs[i]);
  }
}




void draw(){
  background(0,0,0);
 for (int i=0; i < balls.length; i++)
  {
  balls[i].draw();
  if (!paused){
    balls[i].move();
    
}
}


for (int i=0; i<balls.length; i++)
  {
    // Compare each ball with any untested others
    for (int j=i+1; j<balls.length; j++)
    {
      if (balls[i].hasCollidedWith(balls[j]))
      {
        balls[i].bounce(balls[j]);
      }
    }
  }


  fill(255);
  textSize(13);
  textAlign(LEFT);
    
    text("Colour = Genre",15,30);
    text("Speed = BPM", 15, 44);
    text("Size = Release Year", 15, 55);
    text("Border = AM=YELLOW, PM=BLUE", 15,67);
    text("Trail = Features", 15, 78);


fill(255);
textAlign(RIGHT);
text("SPACE to PAUSE/RESUME", 975, 25);


noFill();
stroke(255,255,255);
strokeWeight(8);

circle(width/2, height/2, ringSize + ringPulse*1.5);
ringPulse= lerp(ringPulse, 500, 0.15);
}


void keyPressed(){
  if (key == ' '){
  paused = !paused;
  pauseSound.play();
}
}

 
 
 
