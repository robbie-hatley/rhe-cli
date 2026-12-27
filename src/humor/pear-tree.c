
// pear-tree.c

#include <stdio.h>

const char* ordinals[12] = {
    "first", "second", "third", "fourth", "fifth", "sixth",
    "seventh", "eighth", "ninth", "tenth", "eleventh", "twelfth"
};

const char* gifts[12] = {
   "a partridge in a pear tree.\n",
   "two turtle doves,\n",
   "three French hens, ",
   "four calling birds, ",
   "five gold rings;\n",
   "six geese a-laying, ",
   "seven swans a-swimming,\n",
   "eight maids a-milking, ",
   "nine ladies dancing, ",
   "ten lords a-leaping,\n",
   "eleven pipers piping, ",
   "twelve drummers drumming, "
};

void sing_day(int day) {
   printf("On the %s day of Christmas my true love gave to me\n", ordinals[day]);
   for ( int gift = day ; gift >= 0 ; --gift ) {
      if ( gift == 0 && day > 0 ) {
         printf("and %s", gifts[0]);
      }
      else {
         printf("%s", gifts[gift]);
      }
   }
   printf("\n");
}

int main(void) {
   for ( int day = 0 ; day < 12 ; ++day ) {
      sing_day(day);
   }
   return 0;
}
