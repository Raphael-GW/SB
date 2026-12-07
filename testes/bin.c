#include <stdio.h>
#include "bin.h"

int main (){
  int n, r;
  scanf ("%d", &n);

  r = bin (n);
  printf ("%dn", r);
  return 0;
}
