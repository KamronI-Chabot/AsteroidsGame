class Spaceship extends Floater
{
  private int flameTimer;

  public Spaceship()
  {
    corners = 5;
    xCorners = new int[] {18, 8, -12, -12, 8};
    yCorners = new int[] {0, -5, -5, 5, 5};
    myColor = color(245);
    myCenterX = 250;
    myCenterY = 250;
    myXspeed = 0;
    myYspeed = 0;
    myPointDirection = 0;
    flameTimer = 0;
  }

  public void accelerate(double dAmount)
  {
    super.accelerate(dAmount);
    flameTimer = 6;
  }

  public double getX()
  {
    return myCenterX;
  }

  public double getY()
  {
    return myCenterY;
  }

  public double getXspeed()
  {
    return myXspeed;
  }

  public double getYspeed()
  {
    return myYspeed;
  }

  public double getPointDirection()
  {
    return myPointDirection;
  }

  public void hyperspace()
  {
    myXspeed = 0;
    myYspeed = 0;
    myCenterX = (int)(Math.random() * width);
    myCenterY = (int)(Math.random() * height);
    myPointDirection = (int)(Math.random() * 360);
    flameTimer = 0;
  }

  public void show()
  {
    float dRadians = (float)(myPointDirection * (Math.PI / 180));
    translate((float)myCenterX, (float)myCenterY);
    rotate(dRadians);

    if (flameTimer > 0)
    {
      float len = (float)(Math.random() * 8);
      noStroke();
      fill(255, 90, 0);
      triangle(-15, -5, -32 - len, 0, -15, 5);
      fill(255, 190, 0);
      triangle(-15, -3, -25 - len / 2, 0, -15, 3);
      fill(255, 255, 220);
      triangle(-15, -1.5, -20, 0, -15, 1.5);
      flameTimer--;
    }

    stroke(140, 10, 10);
    strokeWeight(1);
    fill(215, 30, 30);
    quad(2, -6, -6, -14, -14, -14, -10, -6);
    quad(2, 6, -6, 14, -14, 14, -10, 6);


    fill(90);
    stroke(50);
    rect(-16, -4, 4, 8);

    stroke(170);
    fill(myColor);
    beginShape();
    vertex(-12, -6);
    vertex(6, -6);
    vertex(14, -3.5);
    vertex(20, 0);
    vertex(14, 3.5);
    vertex(6, 6);
    vertex(-12, 6);
    endShape(CLOSE);

    noStroke();
    fill(215, 30, 30);
    triangle(14, -3.5, 20, 0, 14, 3.5);
    rect(-7, -6, 2, 12);

    stroke(60, 70, 90);
    strokeWeight(1.5);
    fill(80, 180, 255);
    ellipse(5, 0, 7, 7);
    noStroke();
    fill(255, 255, 255, 200);
    ellipse(3.8, -1.3, 2.2, 2.2);
    strokeWeight(1);

    rotate(-1 * dRadians);
    translate(-1 * (float)myCenterX, -1 * (float)myCenterY);
  }
}
