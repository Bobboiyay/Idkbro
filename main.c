#include <stdio.h>
#include <math.h>

extern unsigned long rdrand64();
extern unsigned long rand(unsigned long min, unsigned long max);
extern unsigned long strlen(char* string);
extern char* itoa(long num);
#define maxnum 10000
#define poolsize 500000000

int main() {
    printf("%s", itoa(243));
    //printf("%ld", someting);
    /*
    int numericalData[maxnum] = {0};
    for (int i = 0; i < poolsize; i++) {
        unsigned long randnum = rand(0, maxnum - 1);
        //printf("%lu\n", randnum + 1);
        numericalData[randnum]++;
    }
    float stddev = 0;
    for (int a = 0; a < maxnum; a++) {
        printf("%d: %d\n", a + 1, numericalData[a]);
        stddev += fabs(numericalData[a]-(poolsize/maxnum))/maxnum;
    }
    printf("stddev: %f\nrandomness: %f%%\n", stddev, 100-(stddev*maxnum/poolsize*100));
    */return 0;
}