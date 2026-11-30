class Asteroid extends Floater {
  private double rotSpeed;
  public Asteroid(){
    rotSpeed = (int)(Math.random()*6)-3;
    corners = 6;
    xCorners = new int[] {-5, 7, 13, 6, -5, -11};
    yCorners = new int[] {-8, -10, 0, 10, 8, 0};
    myCenterX = (double)(Math.random()*800);
    myCenterY = (double)(Math.random()*800);
    myXspeed = (double)(Math.random()*1)-0.5;
    myYspeed = (double)(Math.random()*1)-0.5;
    myColor = (int)(Math.random()*155)+100;
  }
  
  public void move(){
    super.move();
    myCenterX += myXspeed;
    myCenterY += myYspeed;
    myPointDirection += rotSpeed;
  }
  
  public double getX(){
    return myCenterX;
  }
  
  public double getY(){
    return myCenterY;
  }
}
