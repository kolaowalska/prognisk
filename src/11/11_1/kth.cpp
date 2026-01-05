// algorytm wykonuje 3/2 n - 2 porownan

if (n % 2 == 0) {
    if (tab[0] > tab[1]) {
        max = tab[0];
        min = tab[1];
    } else {
        max = tab[1];
        min = tab[0];
    }
    i = 2;
} else {
    max = tab[0];
    min = tab[0]
    i = 1;
}

while (i < n - 1) {
    if (tab[i] > tab[i + 1]) {
        if (tab[i] > max) max = tab[i];
        if (tab[i + 1] < min) min = tab[i + 1];
    } else {
        if (tab[i + 1] > max) max = tab[i + 1];
        if (tab[i] < min) min = tab[i];
    }
    i += 2;
}