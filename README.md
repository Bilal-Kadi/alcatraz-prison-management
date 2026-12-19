# Alcatraz — Prison Management System (C++)

![C++17](https://img.shields.io/badge/C%2B%2B-17-blue)
![License: MIT](https://img.shields.io/badge/license-MIT-green)
[![C++ Build](https://github.com/Bilal-Kadi/alcatraz-prison-management/actions/workflows/build.yml/badge.svg)](https://github.com/Bilal-Kadi/alcatraz-prison-management/actions/workflows/build.yml)

An object-oriented C++ console application modeling a prison management system with **People**, **Inmates**, and **Staff** members, complete with inheritance, function overloading, and file-based record storage.

---

## Project Structure

```text
alcatraz-prison-management/
├── include/
│   ├── Person.h         # Base Person class declaration
│   ├── Inmate.h         # Inmate subclass (inherits from Person)
│   └── Staff.h          # Staff subclass (inherits from Person)
├── src/
│   ├── main.cpp         # Interactive console menu entry point
│   ├── Person.cpp       # Person implementation & file I/O (data/people.txt)
│   ├── Inmate.cpp       # Inmate implementation
│   └── Staff.cpp        # Staff implementation & overloaded salary methods
├── data/
│   └── .gitkeep         # Runtime storage directory for people.txt
├── Makefile
├── LICENSE
└── README.md
```

---

## Class Design

```mermaid
classDiagram
    class Person {
        -int age
        -float height
        -float weight
        -string fullName
        -string id
        -string nationality
        +static vector~Person~ persons
        +addPerson()
        +displayInfo() const
        +writeDataToFile()
        +readDataFromFile()
        +updateDataInFile()
        +removeDataFromFile()
    }

    class Inmate {
        -string cage
        -string sentenceStart
        -string felony
        -int sentenceLength
        +addPerson()
        +displayInfo()
    }

    class Staff {
        -string job
        -string address
        -int salary
        -int yearJoined
        +incrementSalary(double percentage)
        +incrementSalary(int monthlyBonus)
        +incrementSalary(double percentage, int monthlyBonus)
        +addPerson()
        +displayInfo()
    }

    Person <|-- Inmate
    Person <|-- Staff
```

### OOP Concepts Demonstrated
- **Encapsulation:** Private attributes with public getters, setters, and constructors/virtual destructors.
- **Inheritance:** `Inmate` and `Staff` extend the base `Person` class with domain-specific attributes and behaviors.
- **Function Overloading:** `Staff::incrementSalary(...)` supports percentage-based raises, flat monthly bonuses, or both combined.
- **File Persistence:** `Person` reads and appends records to `data/people.txt`.

---

## Build & Run

### Prerequisites
- A C++17 compiler (`g++` / MinGW-w64 / Clang)
- `make` (optional — you can also compile directly with `g++`)

### Using `g++` directly

**Windows (PowerShell / Command Prompt):**
```powershell
mkdir build -Force
g++ -std=c++17 -Wall -Wextra -Iinclude src/main.cpp src/Person.cpp src/Inmate.cpp src/Staff.cpp -o build/alcatraz.exe
.\build\alcatraz.exe
```

**Linux / macOS:**
```bash
mkdir -p build
g++ -std=c++17 -Wall -Wextra -Iinclude src/*.cpp -o build/alcatraz
./build/alcatraz
```

### Using `make`

```bash
make
make run
```

To remove build artifacts:
```bash
make clean
```

> **Note:** Run the executable from the repository root so it can access `data/people.txt`.

---

## License

This project is licensed under the [MIT License](LICENSE).
