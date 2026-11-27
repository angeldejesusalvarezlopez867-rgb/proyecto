class Productor {
  final int id;
  String nombre;
  String especialidad;
  String municipio;
  String telefono;
  double? latitud;
  double? longitud;

  Productor({
    required this.id,
    required this.nombre,
    required this.especialidad,
    required this.municipio,
    required this.telefono,
    this.latitud,
    this.longitud,
  });

  static int _siguienteId = 4;

  static final List<Productor> _items = [
    Productor(
      id: 1,
      nombre: "Taller Los Altos",
      especialidad: "Joyería en ámbar",
      municipio: "Simojovel",
      telefono: "919 100 2030",
    ),
    Productor(
      id: 2,
      nombre: "Doña Rosa",
      especialidad: "Alfarería tradicional",
      municipio: "Amatenango del Valle",
      telefono: "967 110 2233",
    ),
    Productor(
      id: 3,
      nombre: "Finca El Chavito",
      especialidad: "Café de altura",
      municipio: "Chenalhó",
      telefono: "967 145 8899",
    ),
  ];

  static List<Productor> todos() => List.unmodifiable(_items);

  static void crear({
    required String nombre,
    required String especialidad,
    required String municipio,
    required String telefono,
    double? latitud,
    double? longitud,
  }) {
    _items.add(
      Productor(
        id: _siguienteId++,
        nombre: nombre,
        especialidad: especialidad,
        municipio: municipio,
        telefono: telefono,
        latitud: latitud,
        longitud: longitud,
      ),
    );
  }

  static void actualizar(Productor productorEditado) {
    final index = _items.indexWhere((p) => p.id == productorEditado.id);
    if (index != -1) {
      _items[index] = productorEditado;
    }
  }

  static void eliminar(int id) {
    _items.removeWhere((p) => p.id == id);
  }
}