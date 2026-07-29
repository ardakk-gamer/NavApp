#include <iostream>
#include <vector>
#include <queue>
#include <cmath>
#include <algorithm>

using namespace std;

struct Edge {
    int target;
    double weight;
};

struct Node {
    int id; // id_t yerine standart int kullanıyoruz
    double x, y;
    vector<Edge> neighbors;
};

int main(int argc, char* argv[]) {
    // Şimdilik test amaçlı veya standart dönüş yapısı
    cout << "{\n  \"status\": \"success\"\n}\n";
    return 0;
}
