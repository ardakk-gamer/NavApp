.PHONY: all build run clean

# İşletim sistemine göre binary uzantısı (Windows için .exe, Linux/Mac için boş)
ifeq ($(OS),Windows_NT)
    TARGET = python/dijkstra_engine.exe
    CXXFLAGS = -O3
else
    TARGET = python/dijkstra_engine
    CXXFLAGS = -O3
endif

all: build run

# 1. Adım: C++ motorunu derle
build:
	@echo "C++ motoru derleniyor..."
	g++ $(CXXFLAGS) cpp/dijkstra_engine.cpp -o $(TARGET)
	@echo "Derleme tamamlandı: $(TARGET)"

# 2. Adım: Flask sunucusunu başlat
run:
	@echo "DNS güncelleniyor..."
	sudo sh -c 'echo "nameserver 8.8.8.8" > /etc/resolv.conf'
	@echo "Flask sunucusu localhost:1200 üzerinde başlatılıyor..."
	python3 python/app.py	

# Temizlik
clean:
	@echo "Derlenen dosyalar temizleniyor..."
	rm -f python/dijkstra_engine python/dijkstra_engine.exe
