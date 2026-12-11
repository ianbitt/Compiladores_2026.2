fun suja() {
    var x[4];
    var i;
    for (i = 0; i < 4; i++) { x[i] = 99; }
    return 0;
}
fun conta() {
    var a[4];
    var i;
    var s = 0;
    a[2] = 7;
    for (i = 0; i < 4; i++) { s += a[i]; }
    return s;
}
main {
    return suja() + conta();
}
