void setup(){
  size(500,500);
}

void draw(){
  roundel(width/2, height/2,random(0,2));
  roundel(width/4, height/4,2);
  roundel(width/4*3,height/4,2);
  roundel(width/4,height/4*3,3);
  roundel(width/4*3,height/4*3,1);
}
void roundel(float x, float y, float scale){
  noStroke();
  fill(250,150,40);
  circle(x,y,140*scale);
  fill(0,35,100);
  circle(x,y,100*scale);
  fill(255);
  circle(x,y,60*scale);
  fill(140,70,10);
  circle(x,y,20*scale);
} 