var v[5];
var i;
var s;
main {
    for (i = 0; i < 5; i++) {
        v[i] = i * i;
    }
    for (i = 0; i < 5; i++) {
        s += v[i];
    }
    return s;
}
