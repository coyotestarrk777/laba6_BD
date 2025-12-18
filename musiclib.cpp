#include <iostream>
#include <string>
#include <vector>
#include <ctime>

// Класс для представления Жанра
class Genre {
public:
    int genre_id;
    std::string name;
    std::string description;

    // Конструктор класса Genre
    Genre(int id, const std::string& n, const std::string& desc)
        : genre_id(id), name(n), description(desc) {}
    
    void display() const { // метод для вывода информации
        std::cout << "Жанр ID: " << genre_id << ", Название: " << name << std::endl;
    }
};

// Класс для представления Исполнителя
class Artist {
public:
    int artist_id;
    std::string name;
    std::string country;
    std::string biography;

    Artist(int id, const std::string& n, const std::string& c, const std::string& bio)
        : artist_id(id), name(n), country(c), biography(bio) {}
    
    void display() const {
        std::cout << "Исполнитель ID: " << artist_id << ", Имя: " << name << ", Страна: " << country << std::endl;
    }
};

// Класс для представления Альбома
class Album {
public:
    int album_id;
    std::string title;
    int artist_id; // Внешний ключ к Artist
    int release_year;

    Album(int id, const std::string& t, int a_id, int year)
        : album_id(id), title(t), artist_id(a_id), release_year(year) {}
    
    void display() const {
        std::cout << "Альбом ID: " << album_id << ", Название: " << title 
                  << ", Год: " << release_year << ", ID Исполнителя: " << artist_id << std::endl;
    }
};

// Класс для представления Трека
class Track {
public:
    int track_id;
    std::string title;
    int album_id;  // Внешний ключ к Album
    int genre_id;  // Внешний ключ к Genre
    int duration_seconds; // Длительность в секундах

    Track(int id, const std::string& t, int al_id, int g_id, int duration)
        : track_id(id), title(t), album_id(al_id), genre_id(g_id), duration_seconds(duration) {}
    
    void display() const {
        std::cout << "Трек ID: " << track_id << ", Название: " << title 
                  << ", Длительность: " << duration_seconds << "с" 
                  << ", ID Альбома: " << album_id << ", ID Жанра: " << genre_id << std::endl;
    }
};