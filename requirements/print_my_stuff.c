#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main(void){
  setreuid(geteuid(),geteuid());
  system("tree /home/laela");
}
