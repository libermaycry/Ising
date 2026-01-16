import java.util.Random;

int wCell = 10;
int threads = 3;
HashMap<Point, Cell> grid;

color c1;
color c2;

float J = 4;

int increment = 1;

void setup () { 
  size(840, 840);
  initGrid();
  colors();
  for (int i=1; i <= threads; i++) {
    thread("t");
  }
}

void initGrid () { 
  grid = new HashMap<Point, Cell>();
  for (int i=0; i<width; i+=wCell) {
    for (int j=0; j<height; j+=wCell) {
      Point p = new Point(i+wCell/2, j+wCell/2);
      Cell c = new Cell(p, int(random(2)) == 0);
      grid.put(p, c);
    }
  }
}

void t () {
  while (true) 
    step();
}

void draw () {
  showGrid();
  logger();
}

void showGrid() {
  for (Cell c : grid.values())
    c.show();
}

void step () {

  Cell c;
  do {
    c = getRandomCell();
  } while (c.onBorder()); 

  int E = 0;

  Point center = c.center;

  if (grid.get(new Point(center.x, center.y - wCell)).value == c.value) {
    E -= increment;
  } else {
    E += increment;
  }

  if (grid.get(new Point(center.x + wCell, center.y)).value == c.value) {
    E -= increment;
  } else {
    E += increment;
  }

  if (grid.get(new Point(center.x, center.y + wCell)).value == c.value) {
    E -= increment;
  } else {
    E += increment;
  }

  if (grid.get(new Point(center.x - wCell, center.y)).value == c.value) {
    E -= increment;
  } else {
    E += increment;
  }

  float P = exp(2*J*E);
  float min = getMin(P);
  float r = random(1);

  if (r < min)
    c.invert();
  
}

float getMin (float P) {
  if (P > 1) return 1;
  else return P;
}

Cell getRandomCell () {
  Object[] values = grid.values().toArray();
  return (Cell) values[new Random().nextInt(values.length)];
}

void colors() {
  c1 = color(random(255), random(255), random(255));
  c2 = color(random(255), random(255), random(255));  
}

void logger() {
  int n1=0, n2=0;
  for (Cell c : grid.values()) {
    if (c.value) n1++;
    else n2++;
  }
  println(n1-n2);
}
