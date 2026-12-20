#include <stdio.h>
#include <stdint.h>
#include "riscv_counters.h"
unsigned int  * uart_a = (unsigned int *)0xC000000;


int main (int argc, char *argv[])
{
  int j;
  unsigned int k;
  unsigned int  *full_addr = (unsigned int *)0xC0005000;
  //for (j=0; j<8; j++) {k = uart_a[j];}
    printf ("Hello from NELMS IOT!\n");
    
    *full_addr = 255;

    full_addr = 0xC0005008 ;
    *full_addr = 10 ;

    full_addr = 0xC0005010 ;
    *full_addr = 11 ;

    full_addr = 0xC0005018 ;
    *full_addr = 12 ;

    full_addr = 0xC0005020 ;
    *full_addr = 13 ;
    

    full_addr = 0xC0005000 ;
    printf(" Value at address 0xC0005000 = %x.\n", *full_addr);

    full_addr = 0xC0005008 ;
    printf(" Value at address 0xC0005008 = 0x%x.\n", *full_addr);

    full_addr = 0xC0005010 ;
    printf(" Value at address 0xC0005010 = 0x%x.\n", *full_addr);

    full_addr = 0xC0005018 ;
    printf(" Value at address 0xC0005018 = 0x%x.\n", *full_addr);

    full_addr = 0xC0005020 ;
    printf(" Value at address 0xC0005020 = %x.\n", *full_addr);


    wait (20000);
    TEST_PASS
    return 0;
}
