int sum(int a, int b) {
  return a + b;
}

class Spacecraft {
  String name;
  DateTime? launchDate;

  // Read-only non-final property
  int? get launchYear => launchDate?.year;

  // Constructor, with syntactic sugar for assignment to members.
  Spacecraft(this.name, this.launchDate) {
    // Initialization code goes here.
  }

  // Named constructor that forwards to the default one.
  Spacecraft.unlaunched(String name) : this(name, null);

  // Method.
  void describe() {
    print('Spacecraft: $name');
    // Type promotion doesn't work on getters.
    var launchDate = this.launchDate;
    if (launchDate != null) {
      int years = DateTime.now().difference(launchDate).inDays ~/ 365;
      print('Launched: $launchYear ($years years ago)');
    } else {
      print('Unlaunched');
    }
  }
}

class Animal {
  String name;
  Animal(this.name);
  void eat() {
    print('$name is eating');
  }

  void sleep() {
    print('$name is sleeping');
  }
}

class Dog extends Animal {
  Dog(String name) : super(name);
  void bark() {
    print('$name is barking');
  }
}

enum PlanetType { terrestrial, gas, ice }

enum Planet {
  mercury(planetType: PlanetType.terrestrial, moons: 0, hasRings: false),
  venus(planetType: PlanetType.terrestrial, moons: 0, hasRings: false),
  uranus(planetType: PlanetType.ice, moons: 27, hasRings: true),
  neptune(planetType: PlanetType.ice, moons: 14, hasRings: true);

  /// A constant generating constructor
  const Planet({
    required this.planetType,
    required this.moons,
    required this.hasRings,
  });

  /// All instance variables are final
  final PlanetType planetType;
  final int moons;
  final bool hasRings;

  /// Enhanced enums support getters and other methods
  bool get isGiant =>
      planetType == PlanetType.gas || planetType == PlanetType.ice;
}

const oneSecond = Duration(seconds: 1);
const milliseconds = Duration(milliseconds: 1200);
const milliseconds2 = Duration(milliseconds: 1100);

Future<void> printWithDelay(String message) async {
  await Future.delayed(milliseconds);
  print(message);
}

Future<void> printWithDelay2(String message) {
  return Future.delayed(milliseconds2).then((_) {
    print(message);
  });
}

/*
  This is a lot of work. Consider raising chickens.
  Llama larry = Llama();
  larry.feed();
  larry.exercise();
  larry.clean();
*/

void test() {
  // var voyager = Spacecraft('Voyager I', DateTime(1977, 9, 5));
  // voyager.describe();
  // print('------1');

  // var voyager3 = Spacecraft.unlaunched('Voyager III');
  // voyager3.describe();
  // print('------2');
  // Dog dog = Dog('dog');
  // dog.eat();
  // dog.sleep();
  // dog.bark();

  // Planet yourPlanet = .mercury;
  // String? a;

  // print(a);

  // if (!yourPlanet.isGiant) {
  //   try {
  //     throw StateError('No astronauts.');
  //     // throw Exception('No astronauts.');
  //   } on StateError catch (e) {
  //     print('StateError: $e');
  //   } on Exception catch (e) {
  //     print('Exception: $e');
  //   } catch (e) {
  //     print('Error: $e');
  //   } finally {
  //     print('Finally');
  //   }
  // }
  // printWithDelay('Hello');
  // printWithDelay2('Hello2');
  double a = 10;
  print(a);
}

enum Food { hay, oats, apple }

enum Activity { grazing, running, lazing }

/// A domesticated South American camelid (Lama glama).
///
/// Andean cultures have used llamas as meat and pack
/// animals since pre-Hispanic times.
///
/// Just like any other animal, llamas need to eat,
/// so don't forget to [feed] them some [Food].
class Llama {
  String? name;

  /// Feeds your llama [food].
  ///
  /// The typical llama eats one bale of hay per week.
  void feed(Food food) {
    // ...
  }

  /// Exercises your llama with an [activity] for
  /// [timeLimit] minutes.
  void exercise(Activity activity, int timeLimit) {
    // ...
  }
}
