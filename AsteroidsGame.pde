Spaceship myShip;
Star[] stars;
ArrayList <Asteroid> rocks;
ArrayList <Bullet> bullets;

public void setup() 
{
  size(800, 800);
  
  myShip = new Spaceship();
  stars = new Star[500];
  rocks = new ArrayList <Asteroid>();
  bullets = new ArrayList <Bullet>();
  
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
  
  for (int i = bullets.size() - 1; i >= 0; i--) {
    bullets.get(i).move();
    bullets.get(i).show();
  }

  
  for (int i = rocks.size() - 1; i >= 0; i--){
    boolean hit = false;
    rocks.get(i).move();
    rocks.get(i).show();
    float d = dist((float)myShip.getX(), (float)myShip.getY(), (float)rocks.get(i).getX(), (float)rocks.get(i).getY());
    if (d < 15)
      rocks.remove(i);
      
    for (int j = bullets.size() - 1; j >= 0 && !hit; j--) {
      float bulletDist = dist((float)bullets.get(j).getX(), (float)bullets.get(j).getY(), (float)rocks.get(i).getX(), (float)rocks.get(i).getY());
      if (bulletDist < 15) {
        bullets.remove(j);
        rocks.remove(i);
        hit = true;
      }
    }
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
    else if (key == ' ') {
      bullets.add(new Bullet(myShip)); 
    }
}
