#include <stdio.h>

int main(void) {
    double a, b;

    printf("Enter first number: ");
    scanf("%lf", &a);

    printf("Enter second number: ");
    scanf("%lf", &b);

    printf("Result: %.2f\n", a + b);

    return 0;
}