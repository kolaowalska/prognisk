#include <stdio.h>
using namespace std;

// kopiuje n liczb typu int z zrodla do celu
void kopiuj(unsigned int * cel, unsigned int * zrodlo, unsigned int n);

// zeruje tablice liczb typu int o rozmiarze n
void zeruj(unsigned int * tablica, unsigned int n);

static void print_arr(const char *label, unsigned int *arr, unsigned int n) {
    printf("%s: ", label);
    for (unsigned int i = 0; i < n; i++)
        printf("%u ", arr[i]);
    printf("\n");
}

static void test_kopiuj() {
    printf("=== TEST kopiuj ===\n");

    {
        unsigned int src[5] = {1, 2, 3, 4, 5};
        unsigned int dst[5] = {0, 0, 0, 0, 0};

        kopiuj(dst, src, 5);

        print_arr("src", src, 5);
        print_arr("dst", dst, 5);
        printf("Expected: 1 2 3 4 5\n\n");
    }

    {
        // n = 0 edge case
        unsigned int src[3] = {10, 20, 30};
        unsigned int dst[3] = {7, 7, 7};

        kopiuj(dst, src, 0);

        print_arr("dst (should remain unchanged)", dst, 3);
        printf("Expected: 7 7 7\n\n");
    }

    {
        // partial copy
        unsigned int src[4] = {99, 98, 97, 96};
        unsigned int dst[4] = {0, 0, 0, 0};

        kopiuj(dst, src, 2);

        print_arr("dst (first 2 copied)", dst, 4);
        printf("Expected: 99 98 0 0\n\n");
    }
}

static void test_zeruj() {
    printf("=== TEST zeruj ===\n");

    {
        unsigned int arr[5] = {5, 4, 3, 2, 1};

        zeruj(arr, 5);

        print_arr("arr", arr, 5);
        printf("Expected: 0 0 0 0 0\n\n");
    }

    {
        // n = 0 edge case
        unsigned int arr[3] = {7, 8, 9};

        zeruj(arr, 0);

        print_arr("arr (unchanged)", arr, 3);
        printf("Expected: 7 8 9\n\n");
    }

    {
        // partial zeroing
        unsigned int arr[4] = {10, 11, 12, 13};

        zeruj(arr, 2);

        print_arr("arr (first 2 zeroed)", arr, 4);
        printf("Expected: 0 0 12 13\n\n");
    }
}

int main() {
    test_kopiuj();
    test_zeruj();
    return 0;
}
