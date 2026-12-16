int spec(int c1, int c2, int a, int b, int c, int d) {
	int t1;
	if (c1) {
		if (c2) {
			t1 = a + b;
		}
		else {
			t1 = c * d;
		}
	}
	else {
		t1 = c * d;
	}
	return t1;
}

