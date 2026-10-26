void setup()
{
  size(600,600);
}

void draw()
{
  background(255,236,149);
  
  if(mouseX< width/2)
  {
    ellipse(mouseX,mouseY,80,80);
  }
  else
  {
    rect(mouseX,mouseY,80,80);
  }
}