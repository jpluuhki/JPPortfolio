int angle;

void setup(){
  size(500,500, P3D);
}

void draw(){
  background(255,255,255);
  stroke(255,0,0);
  strokeWeight(5.0);
 
  lights();
  pushMatrix();
  translate(160,160,-160);
  //rotateX(radians(angle));
  rotateX(radians(frameCount));
 // rotateY(radians(frameCount*5));
  scale(0.2,4,2);
  box(60,60,60);
  popMatrix();
  
  pushMatrix();
  noStroke(); //makes sphere invisible
  translate(160,160,-160);
  sphere(80);
  popMatrix();
  
 // angle = angle + 1;
}
void lights(){
  directionalLight(51,102,126,-1,0,0);
}