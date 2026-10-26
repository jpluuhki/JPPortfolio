String s = "idk";


void setup() {
  size(300,300);
  textSize(18);
}
void draw(){
  background(64);
  int y=20;
  
  for(String t : split(s, " ")){
    fill(255,100);
    text(t,20,y);
    println(t.length());
    float len = t.length();
    len=map(len,0,10,0,width-40);
    rect(20, y-18,len*20,28);
    fill(255);
    text(t,20,y);
    y+=30;
  }
}

//printArray(split(s, "a"));