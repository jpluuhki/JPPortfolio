musicData[] songs;
Ball[] balls;
boolean paused = false;

void setup(){
  size(700,700);
  
  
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
   // balls[j] = new Ball(songs[j]);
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
//color(255,255,255);
  fill(255);
  textSize(13);
  textAlign(LEFT);
    
    text("Colour = Genre",15,25);
    text("Speed = BPM", 15, 35);
    text("Size = Release Year", 15, 45);
    text("Border = AM=YELLOW, PM=BLUE", 15, 55);

fill(255);
textAlign(RIGHT);
text("SPACE to PAUSE/RESUME", 675, 25);
}


void keyPressed(){
  if (key == ' '){
  paused = !paused;
}
}

 
 
 