fun f(a, b) {
    var r;
    r = (a >= b) && !(a == 7) || 0;
    r *= 10 + 1;
    return -r;
}
main {
    return f(9, 3) + f(7, 3) + f(1, 3);
}