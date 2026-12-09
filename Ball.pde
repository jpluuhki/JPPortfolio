class Ball
{
  musicData song;
  
  float x, y;                   // Ball position.
  float diameter;               // Ball diameter.
  color colour;                 // Ball colour.
  float dx,dy;
  ArrayList<PVector> trail = new ArrayList<PVector>();
  
  boolean hasCollidedWith(Ball anotherBall)
{
  if (dist(x, y, anotherBall.x, anotherBall.y) <= (diameter+anotherBall.diameter)/2)
  {
    return true;
  }
  return false;
}
 

 
 
  Ball(musicData song) // constructor
  {
    this.song = song;
   println("Received: " + song);
   println("Stored: " + this.song);
    
    if(this.song == null){
      println("ERROR: Song is null!");
    } else {
      println("Release year:" + this.song.releaseYear);
      diameter = map(this.song.releaseYear, 1977, 2026, 20, 55); // size of ball scales based on the release year of the song
      x = random(diameter, width);
      y = random(diameter, height);
    }

  if (this.song == null) {
  println("ERROR: Ball received no song");
 } else {
  println("Genre received: " + this.song.genre);

  if ("Hip Hop".equals(this.song.genre)) {
    colour = color(131, 100, 255);
  } else if ("RNB".equals(this.song.genre)){
    colour=color(100,255,223);
  } else if ("Pop".equals(this.song.genre)){
    colour=color(255,100,100);
  } else if ("J-Pop".equals(this.song.genre)){
    colour=color(255,13,239);
  } else if ("Jazz Rap".equals(this.song.genre)){
    colour=color(85,67,15);
  } else {
    colour=color(255,0,0);
  }
 
  float speed = map(this.song.BPM, 60, 200, 1, 7);
  
  dx = random(-speed, speed);
  dy = random(-speed, speed);
  
}
  }
  
  
  
  
  
  void draw()
  {
    if (song == null){
      //println("Missing song");
      return;
    }
   
if("Yes".equals(this.song.features)){
  trail.add(new PVector(x, y));

  if (trail.size() > 30) {
    trail.remove(0);
  }

  noStroke();

  for (int i = 0; i < trail.size(); i++) {
    float alpha = map(i, 0, trail.size(), 20, 150); // controls transparency of the trail

    fill(colour, alpha);
    circle(trail.get(i).x, trail.get(i).y, diameter * 0.7);
  }
}
  
    fill(colour);
    circle(x, y, diameter);
    
    if(this.song == null){
  println("ERROR: Invalid Time!");
  } else {
  if ("AM".equals(this.song.time)){
    stroke(255,255,0);
   // strokeWeight(3);
  } else if("PM".equals(this.song.time)){
    stroke(0,150,255);
   // strokeWeight(3);
    
  }
  
  strokeWeight(3);
  noFill();
  circle(x,y,diameter);
    
    fill(0);
    textSize(10);
    textAlign(CENTER);
    
    text(song.songNumber + ".", x, y);
    text(song.genre, x, y+8);
    
  
    textSize(8);
    text(song.artistName,x, y-8);
   
    
  }
  }
  
  void move(){
     if (x <= diameter/2) dx = abs(dx);          // -- make dx positive so ball moves right.
    if (y <= diameter/2) dy = abs(dy);         // -- make dy positive so ball moves down.
    if (x >= width-diameter/2) dx = -abs(dx);  // -- make dx negative so ball moves left.
    if (y >= height-diameter/2) dy = -abs(dy); // -- make dy negative so ball moves up.
    
    x=x+dx;
    y=y+dy;
    
    
float distance = dist(x, y, width/2, height/2);
if (distance + diameter/2 >= ringSize/2) {

  // Calculate direction towards the centre
  float angle = atan2(y - height/2, x - width/2);

  // Push the ball back inside the ring
  float allowedDistance = ringSize/2 - diameter/2;

  x = width/2 + cos(angle) * allowedDistance;
  y = height/2 + sin(angle) * allowedDistance;

 // Reverse movement
  dx = -dx;
  dy = -dy;

   //Make ring pulse
  ringPulse = 80;
}
  }
void bounce(Ball anotherBall)
{
  // Calculate bounce angle of the two balls.
  float collisionAngle = atan2(anotherBall.y-y, anotherBall.x-x);
  float collisionX = cos(collisionAngle);
  float collisionY = sin(collisionAngle);
  float collisionXTangent = cos(collisionAngle+HALF_PI);
  float collisionYTangent = sin(collisionAngle+HALF_PI);
  float collisionPx = x + diameter/2*collisionX;
  float collisionPy = y + diameter/2*collisionY;
 
  float v1 = sqrt(dx*dx + dy*dy);
  float v2 = sqrt(anotherBall.dx*anotherBall.dx+anotherBall.dy*anotherBall.dy);
 
  float d1 = atan2(dy, dx);
  float d2 = atan2(anotherBall.dy, anotherBall.dx);
 
  float v1x = v1*cos(d1-collisionAngle);
  float v1y = v1*sin(d1-collisionAngle);
 
  float v2x = v2*cos(d2-collisionAngle);
  float v2y = v2*sin(d2-collisionAngle);
 
  dx = collisionX*v2x + collisionXTangent*v1y;
  dy = collisionY*v2x + collisionYTangent*v1y;
 
  x = collisionPx - 0.5*diameter*collisionX;
  y = collisionPy - 0.5*diameter*collisionY;
 
  anotherBall.dx = collisionX*v1x + collisionXTangent*v2y;
  anotherBall.dy = collisionY*v1x + collisionYTangent*v2y;
 
  anotherBall.x = collisionPx + 0.5*anotherBall.diameter*collisionX;
  anotherBall.y = collisionPy + 0.5*anotherBall.diameter*collisionY;
  

  }
}

  
