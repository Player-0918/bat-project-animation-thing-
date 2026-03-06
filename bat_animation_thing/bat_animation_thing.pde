public int x = 50;
public int y = 200;
public int speed = 1;
public int dir = 1;

void setup() 
{
  size(600, 400);
  background(54,51,51);
}

void draw() 
{
  background(54,51,51);
  x = x + speed * dir;
  if (x >= 550 || x <= 50) {
    dir = -dir;
  }

  drawBat(x, y);
}

void drawBat(int bx, int by) {
  fill(0);
  ellipse(bx, by, 40, 20); // body
  drawWings(bx, by);
  drawEars(bx, by);
  drawEyes(bx, by);
  drawTeeth(bx, by);
}

void drawWings(int bx, int by) {
  triangle(bx - 20, by, bx - 60, by - 20, bx - 60, by + 20); // left wing
  triangle(bx + 20, by, bx + 60, by - 20, bx + 60, by + 20); // right wing
}

void drawEars(int bx, int by) {
  triangle(bx - 10, by - 10, bx - 5, by - 30, bx, by - 10); // left ear
  triangle(bx + 10, by - 10, bx + 5, by - 30, bx, by - 10); // right ear
}

void drawEyes(int bx, int by) {
  fill(255, 0, 0); // red color
  ellipse(bx - 8, by - 3, 5, 5); // left eye
  ellipse(bx + 8, by - 3, 5, 5); // right eye
}

void drawTeeth(int bx, int by) {
  fill(255); // white color
  triangle(bx - 5, by + 5, bx - 2, by + 5, bx - 3.5, by + 10); // left tooth
  triangle(bx + 5, by + 5, bx + 2, by + 5, bx + 3.5, by + 10); // right tooth
}
