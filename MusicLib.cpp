#include <iostream>
#include <string>
#include <vector>

// Класс для представления Жанра
class Genre {
public:
    int genre_id;
    std::string name;
    std::string description;

    Genre(int id, const std::string& n, const std::string& desc)
        : genre_id(id), name(n), description(desc) {}
    
    void display() const {
        std::cout << "Жанр: " << name << " (ID: " << genre_id << ")" << std::endl;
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
        std::cout << "Исполнитель: " << name << " [" << country << "] (ID: " << artist_id << ")" << std::endl;
    }
};

// Класс для представления Альбома
class Album {
public:
    int album_id;
    std::string title;
    int artist_id; 
    int release_year;

    Album(int id, const std::string& t, int a_id, int year)
        : album_id(id), title(t), artist_id(a_id), release_year(year) {}
    
    void display() const {
        std::cout << "Альбом: '" << title << "' (" << release_year << ") ID Арт.: " << artist_id << std::endl;
    }
};

// Класс для представления Трека
class Track {
public:
    int track_id;
    std::string title;
    int album_id;
    int genre_id;
    int duration_seconds;

    Track(int id, const std::string& t, int al_id, int g_id, int duration)
        : track_id(id), title(t), album_id(al_id), genre_id(g_id), duration_seconds(duration) {}
    
    void display() const {
        std::cout << "  - Трек: " << title << " [" << duration_seconds << "s] ID: " << track_id << std::endl;
    }
};

// Класс для представления Плейлиста (Нововведение)
class Playlist {
public:
    int playlist_id;
    std::string title;
    std::string description;
    std::vector<int> track_ids; // Список ID треков в плейлисте

    Playlist(int id, const std::string& t, const std::string& desc)
        : playlist_id(id), title(t), description(desc) {}

    void addTrack(int track_id) {
        track_ids.push_back(track_id);
    }

    void display() const {
        std::cout << "=== ПЛЕЙЛИСТ: " << title << " ===" << std::endl;
        std::cout << "Описание: " << description << std::endl;
        std::cout << "Количество треков: " << track_ids.size() << std::endl;
        std::cout << "ID включенных треков: ";
        for (int id : track_ids) std::cout << id << " ";
        std::cout << "\n================================" << std::endl;
    }
};

int main() {
    // 1. Создаем объекты (симуляция данных из БД)
    Artist art(1, "Radiohead", "UK", "Alt Rock band");
    Album alb(1, "OK Computer", 1, 1997);
    Track tr1(1, "Paranoid Android", 1, 2, 383);
    Track tr2(2, "Karma Police", 1, 2, 261);

    // 2. Создаем плейлист и добавляем треки
    Playlist myFavs(1, "My Morning Mix", "Energy for the day");
    myFavs.addTrack(tr1.track_id);
    myFavs.addTrack(tr2.track_id);

    // 3. Вывод информации
    art.display();
    alb.display();
    tr1.display();
    tr2.display();
    std::cout << std::endl;
    myFavs.display();

    return 0;
}