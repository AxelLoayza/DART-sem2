
class Drone {
  int id;
  double capacidadDeCargaKg;
  double autonomiaMin;

  Drone({
    required this.id,
    required this.capacidadDeCargaKg,
    required this.autonomiaMin,
  });

  void mostrarFicha() {
    print(
      'Drone ID: $id | Carga: $capacidadDeCargaKg kg | Autonomía: $autonomiaMin min',
    );
  }
}


class DroneMaritimo extends Drone {
  String resistenciaCorrosion;

  DroneMaritimo({
    required int id,
    required double capacidadDeCargaKg,
    required double autonomiaMin,
    required this.resistenciaCorrosion,
  }) : super(
          id: id,
          capacidadDeCargaKg: capacidadDeCargaKg,
          autonomiaMin: autonomiaMin,
        );

  @override
  void mostrarFicha() {
    super.mostrarFicha();
    print('Resistencia a la corrosión: $resistenciaCorrosion');
  }
}


void main() {

  Drone droneA1 = Drone(
    id: 1,
    capacidadDeCargaKg: 4.5,
    autonomiaMin: 25.3,
  );
  droneA1.mostrarFicha();

  print('---');

  DroneMaritimo droneMar = DroneMaritimo(
    id: 2,
    capacidadDeCargaKg: 6.0,
    autonomiaMin: 40.0,
    resistenciaCorrosion: 'Alta (grado marino)',
  );
  droneMar.mostrarFicha();
}
