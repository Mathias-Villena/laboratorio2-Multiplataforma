// EJERCICIO 1: Clases y Constructores Básicos
// Una empresa administra su flota de drones de reparto

// 1. Clase base Drone con al menos tres propiedades relevantes
class Drone {
  String id;
  double capacidadCargaKg;
  double autonomiaMin;

  // 2. Constructor
  Drone({
    required this.id,
    required this.capacidadCargaKg,
    required this.autonomiaMin,
  });

  // 2. Método mostrarFicha() que imprime la información del dron en una sola línea
  void mostrarFicha() {
    print('Dron ID: $id, Capacidad: ${capacidadCargaKg}kg, Autonomía: ${autonomiaMin}min');
  }
}

// 3. Subclase DroneMaritimo que agrega una propiedad adicional relacionada con su operación sobre agua
class DroneMaritimo extends Drone {
  String resistenciaCorrosion;

  DroneMaritimo({
    required String id,
    required double capacidadCargaKg,
    required double autonomiaMin,
    required this.resistenciaCorrosion,
  }) : super(id: id, capacidadCargaKg: capacidadCargaKg, autonomiaMin: autonomiaMin);

  // 4. Sobrescribir mostrarFicha() en DroneMaritimo para incluir la nueva propiedad
  @override
  void mostrarFicha() {
    print('Dron Marítimo ID: $id, Capacidad: ${capacidadCargaKg}kg, Autonomía: ${autonomiaMin}min, Resistencia: $resistenciaCorrosion');
  }
}

// FUNCIÓN MAIN REQUERIDA PARA DARTPAD
void main() {
  print('=== EJERCICIO 1: Drones ===');
  
  // Crear dron básico
  final drone1 = Drone(
    id: 'D001',
    capacidadCargaKg: 5.5,
    autonomiaMin: 45.0,
  );
  drone1.mostrarFicha();

  // Crear dron marítimo
  final droneMaritimo1 = DroneMaritimo(
    id: 'DM002',
    capacidadCargaKg: 8.0,
    autonomiaMin: 60.0,
    resistenciaCorrosion: 'Alta',
  );
  droneMaritimo1.mostrarFicha();
}

// EJERCICIO 2: Constructores Personalizados
// Una tienda vende bicicletas inteligentes con distintos paquetes

// 1. Clase BicicletaSmart con propiedades como marca, modelo, anio, tieneGPS y tieneMonitorRitmo
class BicicletaSmart {
  String marca;
  String modelo;
  int anio;
  bool tieneGPS;
  bool tieneMonitorRitmo;

  // Constructor principal
  BicicletaSmart({
    required this.marca,
    required this.modelo,
    required this.anio,
    required this.tieneGPS,
    required this.tieneMonitorRitmo,
  });

  // 2. Constructor con nombre BicicletaSmart.basica(...) que inicialice por defecto tieneGPS=false y tieneMonitorRitmo=false
  BicicletaSmart.basica({
    required this.marca,
    required this.modelo,
    required this.anio,
  }) : tieneGPS = false,
        tieneMonitorRitmo = false;

  // 2. Constructor con nombre BicicletaSmart.premium(...) que inicialice por defecto tieneGPS=true y tieneMonitorRitmo=true
  BicicletaSmart.premium({
    required this.marca,
    required this.modelo,
    required this.anio,
  }) : tieneGPS = true,
        tieneMonitorRitmo = true;

  // 3. Método descripcion() para imprimir detalles
  void descripcion() {
    String gpsText = tieneGPS ? "con GPS" : "sin GPS";
    String monitorText = tieneMonitorRitmo ? "con monitor de ritmo" : "sin monitor de ritmo";
    print('$marca $modelo ($anio) - $gpsText, $monitorText');
  }
}

// FUNCIÓN MAIN REQUERIDA PARA DARTPAD
void main() {
  print('=== EJERCICIO 2: Bicicletas Inteligentes ===');
  
  // 3. Crear dos instancias (una básica y una premium) y imprimir sus detalles
  print('\n--- Bicicleta Básica ---');
  final bicicletaBasica = BicicletaSmart.basica(
    marca: 'Trek',
    modelo: 'FX 1',
    anio: 2023,
  );
  bicicletaBasica.descripcion();

  print('\n--- Bicicleta Premium ---');
  final bicicletaPremium = BicicletaSmart.premium(
    marca: 'Specialized',
    modelo: 'Turbo Vado',
    anio: 2024,
  );
  bicicletaPremium.descripcion();

  print('\n--- Bicicleta Personalizada ---');
  final bicicletaPersonalizada = BicicletaSmart(
    marca: 'Giant',
    modelo: 'Escape 3',
    anio: 2023,
    tieneGPS: true,
    tieneMonitorRitmo: false,
  );
  bicicletaPersonalizada.descripcion();
}

// EJERCICIO 3: Clases Abstractas y Polimorfismo
// Se quiere calcular bonificaciones para personal de un centro de datos

// 1. Clase abstracta Trabajador con propiedades comunes (nombre, salarioMensual) y método abstracto calcularBonificacion()
abstract class Trabajador {
  String nombre;
  double salarioMensual;

  Trabajador({
    required this.nombre,
    required this.salarioMensual,
  });

  // Método abstracto que cada hijo debe implementar
  double calcularBonificacion();

  void mostrarDatos() {
    print('Nombre: $nombre');
    print('Salario: \$${salarioMensual.toStringAsFixed(2)}');
  }
}

// 2. Subclase AdministradorSistemas: bonificación del 18% del salario
class AdministradorSistemas extends Trabajador {
  AdministradorSistemas({
    required String nombre,
    required double salarioMensual,
  }) : super(nombre: nombre, salarioMensual: salarioMensual);

  @override
  double calcularBonificacion() {
    return salarioMensual * 0.18; // 18% del salario
  }
}

// 2. Subclase TecnicoSoporte: bonificación del 10% del salario
class TecnicoSoporte extends Trabajador {
  TecnicoSoporte({
    required String nombre,
    required double salarioMensual,
  }) : super(nombre: nombre, salarioMensual: salarioMensual);

  @override
  double calcularBonificacion() {
    return salarioMensual * 0.10; // 10% del salario
  }
}

// FUNCIÓN MAIN REQUERIDA PARA DARTPAD
void main() {
  print('=== EJERCICIO 3: Sistema de Bonificaciones ===');
  
  // 3. Crear al menos uno de cada tipo, mostrar sus datos y calcular las bonificaciones usando polimorfismo
  List<Trabajador> trabajadores = [
    AdministradorSistemas(nombre: 'Carlos Ruiz', salarioMensual: 3500.0),
    TecnicoSoporte(nombre: 'Ana López', salarioMensual: 2200.0),
    AdministradorSistemas(nombre: 'Miguel Torres', salarioMensual: 4000.0),
    TecnicoSoporte(nombre: 'Sofia Mendez', salarioMensual: 2500.0),
  ];

  print('\n--- Procesando bonificaciones con polimorfismo ---\n');
  
  // Iterar usando polimorfismo - cada objeto llama a su propia implementación de calcularBonificacion()
  for (int i = 0; i < trabajadores.length; i++) {
    Trabajador trabajador = trabajadores[i];
    
    print('TRABAJADOR ${i + 1}:');
    trabajador.mostrarDatos();
    
    double bonificacion = trabajador.calcularBonificacion();
    double totalRecibir = trabajador.salarioMensual + bonificacion;
    
    print('Tipo: ${trabajador.runtimeType}');
    print('Bonificación: \$${bonificacion.toStringAsFixed(2)}');
    print('Total a recibir: \$${totalRecibir.toStringAsFixed(2)}');
    print('${'=' * 40}');
  }
  
  // Calcular totales
  double totalSalarios = 0;
  double totalBonificaciones = 0;
  
  for (Trabajador trabajador in trabajadores) {
    totalSalarios += trabajador.salarioMensual;
    totalBonificaciones += trabajador.calcularBonificacion();
  }
  
  print('\nRESUMEN GENERAL:');
  print('Total salarios: \$${totalSalarios.toStringAsFixed(2)}');
  print('Total bonificaciones: \$${totalBonificaciones.toStringAsFixed(2)}');
  print('Total a pagar: \$${(totalSalarios + totalBonificaciones).toStringAsFixed(2)}');
}