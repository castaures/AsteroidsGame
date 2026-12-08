class Bullet extends Floater {
  public Bullet(Spaceship myShip){
    myCenterX = myShip.getX();
    myCenterY = myShip.getY();
    myXspeed = myShip.getXspeed();
    myYspeed = myShip.getYspeed();
    myPointDirection = myShip.getPointDirection();
    myColor = color(255, 255, 0);
    accelerate(6.0);
  }
  
  public void show(){
    fill(myColor);
    stroke(myColor);
    ellipse((float)myCenterX, (float)myCenterY, 8, 8);
  }
  
  public double getX(){
    return myCenterX;
  }
  
  public double getY(){
    return myCenterY; 
  }
}
