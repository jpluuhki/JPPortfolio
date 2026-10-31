float x,y;

void setup(){
  size(500,500);
  rectMode(CENTER);
  x=width/2;
  y=height/2;
}
void draw(){
  background(120);
  
  rect(x,y,60,60);
  
}

void keyPressed(){
  if (key == 'w'){
  y= y-1;
  }
  if (key=='s'){
  y=y+1;
  }
   if (key == 'a'){
  x= x-1;
  }
  if (key=='d'){
  x=x+1;
  }
}
