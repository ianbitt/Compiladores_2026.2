fun soma(n) {
    var i; var s = 0;
    for (i = n; i > 0; i -= 2) { s += i; }
    return s;
}
var k;
main {
    for (k = 1; k <= 3; k *= 2) { }
    if k == 4 { k = k * 100; }
    return soma(7) + k;
}