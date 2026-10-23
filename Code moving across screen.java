float xPosition;

void setup()
{
  size(600,200);
  fill(0);
  textSize(48);
 
  xPosition = width/2;    // Initialise xPosition to right of sketch (300);
}
 
void draw()
{
  //float xPosition = width/2;
  background(255);
  String message = "Hello again Creative Coders...";
  text(message,xPosition,height/2);
 
  xPosition = xPosition - 1;  // Decrease the value of xPosition by one on each redraw
}