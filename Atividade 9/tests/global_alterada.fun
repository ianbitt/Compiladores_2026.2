var g = 10;
fun dobra() {
  g = g * 2;
  return g;
}
main {
  g = dobra() + dobra();
  return g;
}
