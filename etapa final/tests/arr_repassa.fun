fun soma(v[], n) {
    var i;
    var s;
    for (i = 0; i < n; i++) { s += v[i]; }
    return s;
}
fun dobro(v[], n) {
    return soma(v, n) * 2;
}
fun local() {
    var a[3];
    a[0] = 1; a[1] = 2; a[2] = 3;
    return dobro(a, 3);
}
main {
    return local();
}
