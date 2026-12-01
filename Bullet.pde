class Bullet extends Floater
{
  private int myLife;

  public Bullet(Spaceship theShip)
  {
    myCenterX = theShip.getX();
    myCenterY = theShip.getY();
    myXspeed = theShip.getXspeed();
    myYspeed = theShip.getYspeed();
    myPointDirection = theShip.getPointDirection();
    myColor = color(255, 230, 0);
    myLife = 72;
    accelerate(6.0);
  }

  public void move()
  {
    super.move();
    myLife--;
  }

  public void show()
  {
    // fade out during the last 15 frames
    float fade = 1.0;
    if (myLife < 15)
    {
      fade = myLife / 15.0;
    }
    noStroke();

    for (int k = 5; k >= 1; k--)
    {
      float tx = (float)(myCenterX - myXspeed * k * 0.9);
      float ty = (float)(myCenterY - myYspeed * k * 0.9);
      float size = 7 - k;
      fill(255, 120 - k * 15, 0, (180 - k * 30) * fade);
      ellipse(tx, ty, size, size);
    }
    float glow = (float)(14 + Math.random() * 4);
    fill(255, 200, 0, 70 * fade);
    ellipse((float)myCenterX, (float)myCenterY, glow, glow);

    float angle = (float)Math.atan2(myYspeed, myXspeed);
    translate((float)myCenterX, (float)myCenterY);
    rotate(angle);
    fill(255, 240, 120, 255 * fade);
    ellipse(0, 0, 14, 5);
    fill(255, 255, 255, 255 * fade);
    ellipse(2, 0, 7, 2.5);
    rotate(-angle);
    translate(-(float)myCenterX, -(float)myCenterY);
  }

  public boolean isDead()
  {
    return myLife <= 0;
  }

  public double getX()
  {
    return myCenterX;
  }

  public double getY()
  {
    return myCenterY;
  }
}
