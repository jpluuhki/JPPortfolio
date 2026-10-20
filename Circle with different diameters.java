//float diameter0, diameter1, diameter2, diameter3, diameter4;
float[] diameters;
 
void setup()
{
    size(400,200);
    fill(180,50,50,100);
    noStroke();
 
 diameters = new float [5];
    diameters[0] = 21;
    diameters[1]= 48;
    diameters[2] = 60;
    diameters[3]= 36;
    diameters[4] = 23;
}
 
void draw()
{
    background(255);
    float xPos = 50;
 
 for (int i=0; i<5; i=i+1)
{
    circle(xPos,100,diameters[i]);
    xPos = xPos + 70;
 }
}