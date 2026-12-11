var memo[91];
fun fib(n) {
    var r;
    if n < 2 {
        r = n;
    } else {
        if memo[n] == 0 { memo[n] = fib(n - 1) + fib(n - 2); }
        r = memo[n];
    }
    return r;
}
main {
    return fib(90);
}
