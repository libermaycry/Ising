class Point {

  int x;
  int y;
  
  Point(int x, int y) {
    this.x = x;
    this.y = y;
  }

  @Override
  public int hashCode() {
    final int prime = 31;
    int result = 1;
    result = prime * result + x;
    result = prime * result + y;
    return result;
  }

  @Override
  public boolean equals(Object obj) {
    if (this == obj)
      return true;
    if (obj == null)
      return false;
    if (getClass() != obj.getClass())
      return false;
    Point other = (Point) obj;
    if (x != other.x)
      return false;
    if (y != other.y)
      return false;
    return true;
  }
  
}

class Cell {

  public Point center;
  public boolean value;
  
  Cell(Point p, boolean value) {
    center = p;
    this.value = value;
  }
  
  void show() {
    strokeWeight(0.1);
    if(onBorder()) fill(0);
    else fill(value ? c1 : c2);
    rect(center.x - wCell/2, center.y - wCell/2, wCell, wCell);  
  } 
  
  boolean onBorder() {
    return center.x == wCell/2 
      || center.x == width - wCell/2 
      || center.y == wCell/2 
      || center.y == height - wCell/2;
  }
  
  void invert() {
    value = !value;  
  }
  
}
