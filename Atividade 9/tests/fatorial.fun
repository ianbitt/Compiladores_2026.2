fun fat(n) {
  var r = 1;
  while n > 1 {
    r = r * n;
    n = n - 1;
  }
  return r;
}
main {
  return fat(5) + fat(3);
}
