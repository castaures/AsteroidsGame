Spaceship myShip;
Star[] stars;
ArrayList <Asteroid> rocks;

public void setup() 
{
  size(800, 800);
  
  myShip = new Spaceship();
  stars = new Star[500];
  rocks = new ArrayList <Asteroid>();
  
  for (int i = 0; i<stars.length; i++){
    stars[i] = new Star();
  }
   for (int i = 0; i<50; i++){
    rocks.add(new Asteroid());
  }
  
}
public void draw() 
{
  background(0);
  for (int i = 0; i < stars.length; i++){
    stars[i].show();
  }
  
  for (int i = rocks.size() - 1; i >= 0; i--){
    rocks.get(i).move();
    rocks.get(i).show();
    float d = dist((float)myShip.getX(), (float)myShip.getY(), (float)rocks.get(i).getX(), (float)rocks.get(i).getY());
    if (d < 15)
      rocks.remove(i);
  }
  
  myShip.move();
  myShip.show();
}

void keyPressed() {
    if (key == 'a') {
        myShip.turn(-15);
    } 
    else if (key == 'd') {
        myShip.turn(15);
    } 
    else if (key == 'w') {
        myShip.accelerate(0.2);
    } 
    else if (key == 'h' || key == 'H') {
        myShip.hyperspace();
    }
}
