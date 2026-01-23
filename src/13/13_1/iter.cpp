#include <iostream>
#include <cmath>

void printSpaces(int count) {
    for (int i = 0; i < count; ++i) std::cout << ' ';
}

void drawTree(int N, bool dressed) {
    int H = std::abs(N);
    int globalIdx = 1;

    for (int r = 1; r <= H; ++r) {
        int spaces, chars;
        if (N > 0) {
            spaces = H - r;
            chars = 2 * r - 1;
        } else {
            spaces = r - 1;
            chars = 2 * (H - r) + 1;
        }

        printSpaces(spaces);

        for (int c = 0; c < chars; ++c) {
            char base = (N > 0) ? '*' : '#';
            char decor = (N > 0) ? 'o' : 'x';
            
            if (dressed && (globalIdx % H == 0)) {
                std::cout << decor;
            } else {
                std::cout << base;
            }
            
            globalIdx++;
        }
        std::cout << "\n";
    }

    if (dressed) {
        printSpaces(H - 1);
        char rootChar = (N > 0) ? '#' : '*';
        std::cout << rootChar << "\n";
    }
}

int main() {
    drawTree(5, false);
    std::cout << "\n\n";

    drawTree(5, true);
    std::cout << "\n\n";

    drawTree(-5, true);
    
    return 0;
}
