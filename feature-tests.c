int calculate(int a, int b) {
	    int result;

	        result = a + b * 2;
		    return result;
}

int main() {
	int x;
	int y;

	x = 10;
	y = -5;

	if (x > y) {
		x++;
	} else {
		x--;
	}

	while (x > 0) {
		x--;
	}

	do {
		y++;
	} while (y < 0);

	for (x = 0; x < 10; x++) {

		y = y + 1;
	}

	readint(x);
	writeint(x);
	writestring("Testing complete");

	return x;
}
