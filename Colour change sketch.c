// -- declare globals for colour components:
int r, g, b;
 
// -- initialise globals and define a small canvas:
void setup() {
  size(200, 200);
  r = 0;
  g = 0;
  b = 0;
}
 
// -- set the fill colour in each draw() loop before plotting a rectangle:
void draw() {
  background(254, 232, 134);
  fill(r, g, b);
  rect(50, 50, 100, 100);
  
  keyPressed();
}

void keyPressed()
{
  if (key== 'r') 
  {
    fill(255, 0, 0);
  rect(50, 50, 100, 100);
  }
  if (key== 'g') 
  {
    fill(0, 255, 0);
  rect(50, 50, 100, 100);
  }
   if (key== 'b') 
    {
    fill(0, 0, 255);
  rect(50, 50, 100, 100);
    }   
}
  