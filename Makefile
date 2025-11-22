# Makefile для проекту Calculator
# Автор: Сас Євгеній, IO-31

# Компілятор та прапорці
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++11
LDFLAGS =

# Назви файлів
TARGET = calculator
OBJS = main.o calculator.o

# Правило за замовчуванням
all: $(TARGET)

# Збірка виконуваного файлу
$(TARGET): $(OBJS)
	$(CXX) $(LDFLAGS) -o $(TARGET) $(OBJS)

# Компіляція main.cpp
main.o: main.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c main.cpp

# Компіляція calculator.cpp
calculator.o: calculator.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c calculator.cpp

# Очищення
clean:
	rm -f $(OBJS) $(TARGET)

# Запуск програми
run: $(TARGET)
	./$(TARGET)

# Перезбірка
rebuild: clean all

.PHONY: all clean run rebuild
