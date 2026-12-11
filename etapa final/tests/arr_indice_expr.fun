var v[4];
fun dois() {
    return 2;
}
main {
    v[0] = 3;
    v[3] = 40;
    v[dois()] = 5;
    return v[v[0]] + v[dois()] + v[v[0] - 1];
}
