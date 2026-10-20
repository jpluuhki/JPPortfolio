float x,y;

void setup(){
  size(500,500);
  x=width/2;
  y=height/2;
}

void draw(){
  background(150);
  circle(x,y,60);
  x=x+1;
  y=y+1;
}

// 4 corners, which can move in different directions on its own