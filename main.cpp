#include <iostream>
#include "calculator.h"

int main()
{
    Calculator calc;
    
    std::cout << "Calculator Test Program" << std::endl;
    std::cout << "======================" << std::endl;
    
    std::cout << "5 + 3 = " << calc.Add(5, 3) << std::endl;
    std::cout << "10 - 4 = " << calc.Sub(10, 4) << std::endl;
    std::cout << "7.5 + 2.3 = " << calc.Add(7.5, 2.3) << std::endl;
    
    return 0;
}

