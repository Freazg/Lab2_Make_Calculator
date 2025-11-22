# CMakeLists.txt для проекту Calculator
# Автор: Сас Євгеній, IO-31

cmake_minimum_required(VERSION 3.10)
project(Calculator VERSION 1.0)

# Встановлюємо стандарт C++
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED True)

# Створюємо статичну бібліотеку
add_library(calculator_lib STATIC calculator.cpp)

# Створюємо виконуваний файл
add_executable(calculator main.cpp)

# Зв'язуємо виконуваний файл з бібліотекою
target_link_libraries(calculator calculator_lib)

# Встановлюємо прапорці компілятора
target_compile_options(calculator_lib PRIVATE -Wall -Wextra)
target_compile_options(calculator PRIVATE -Wall -Wextra)
