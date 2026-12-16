int spec(int n) {
    int sum = 0;
    int result;

    for (int i = 0; i < n; i++) {
        sum += i;
        result = sum * 2;
    }

    return result;
}

