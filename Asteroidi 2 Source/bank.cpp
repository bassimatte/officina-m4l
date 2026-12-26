#include <iostream>
#include "Bank.h"
int main(){
using namespace astro;
for(int n=0;n<64;n++){
auto p=factory(n);
std::cout<<"{\"name\":\""<<names[n]<<"\",\"group\":\""<<groups[n/8]<<"\"";
for(int j=0;j<total;j++) std::cout<<",\""<<controls[j].id<<"\":"<<p[j];
std::cout<<"}\n";
}
}
