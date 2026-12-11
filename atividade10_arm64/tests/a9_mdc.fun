fun resto(m, n) {
  while m + 1 > n {
    m = m - n;
  }
  return m;
}
fun mdc(a, b) {
  var r = 0;
  if b == 0 {
    r = a;
  } else {
    r = mdc(b, resto(a, b));
  }
  return r;
}
main {
  return mdc(18, 12);
}
