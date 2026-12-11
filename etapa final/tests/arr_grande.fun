fun g(p) {
    var a[5000];
    var y = 3;
    a[4999] = p;
    a[4999] += y;
    return a[4999] + p + y + a[0];
}
main {
    return g(20);
}
