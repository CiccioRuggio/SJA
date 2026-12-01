n = int(input("Insert a number for fibooooo: "))

def fibDiretta(n):
    if n < 2:
        return n, 1
    a, calls_a = fibDiretta(n - 1)
    b, calls_b = fibDiretta(n - 2)
    return a + b, calls_a + calls_b + 1  # +1 = questa chiamata


def fibMemo(n, memo):
    """Restituisce (F(n), numero di chiamate). Le chiamate che trovano il valore in memo contano."""
    if n in memo:
        return memo[n], 1
    if n < 2:
        memo[n] = n
        return n, 1
    a, calls_a = fibMemo(n - 1, memo)
    b, calls_b = fibMemo(n - 2, memo)
    memo[n] = a + b
    return memo[n], calls_a + calls_b + 1


def fibCycle(n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a

valore, chiamate = fibDiretta(n)
print(f"[ricorsiva] F({n}) = {valore} | chiamate: {chiamate}")

# valore, chiamate = fibMemo(n, {})
# print(f"[memoizzata] F({n}) = {valore} | chiamate: {chiamate}")

# print(f"[ciclo] F({n}) = {fibCycle(n)}")