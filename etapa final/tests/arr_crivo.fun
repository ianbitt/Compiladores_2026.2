var p[100];
var i;
var j;
var primos;
main {
    for (i = 2; i < 100; i++) { p[i] = 1; }
    for (i = 2; i * i < 100; i++) {
        if p[i] == 1 {
            for (j = i * i; j < 100; j += i) { p[j] = 0; }
        }
    }
    for (i = 2; i < 100; i++) { primos += p[i]; }
    return primos;
}
