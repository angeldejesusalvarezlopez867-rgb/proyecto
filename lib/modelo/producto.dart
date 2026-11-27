class Producto {
  final int id;
  final int idCategoria;
  String categoria;
  String nombre;
  String descripcion;
  double precio;
  String unidadMedida;
  String productor;
  String municipio;
  bool destacado;
  String? fotoPath;

  Producto({
    required this.id,
    this.idCategoria = 1,
    required this.categoria,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    this.unidadMedida = 'pieza',
    required this.productor,
    required this.municipio,
    this.destacado = false,
    this.fotoPath,
  });

  static int _siguienteId = 3;

  static final List<Producto> _items = [
    Producto(
      id: 1,
      idCategoria: 1,
      categoria: 'Textiles',
      nombre: 'Huipil bordado',
      descripcion: 'Tejido en telar de cintura',
      precio: 900.00,
      unidadMedida: 'pieza',
      productor: 'Cooperativa Mujeres Tejedoras',
      municipio: 'Zinacantán',
      destacado: true,
    ),
    Producto(
      id: 2,
      idCategoria: 2,
      categoria: 'Alimentos',
      nombre: 'Café de olla molido',
      descripcion: 'Tostado artesanal de altura',
      precio: 180.00,
      unidadMedida: 'kg',
      productor: 'Finca El Chavito',
      municipio: 'Chenalhó',
      destacado: false,
    ),
  ];

  static List<Producto> todos() => List.unmodifiable(_items);

  static void crear({
    int idCategoria = 1,
    required String categoria,
    required String nombre,
    required String descripcion,
    required double precio,
    String unidadMedida = 'pieza',
    required String productor,
    required String municipio,
    bool destacado = false,
    String? fotoPath,
  }) {
    _items.add(
      Producto(
        id: _siguienteId++,
        idCategoria: idCategoria,
        categoria: categoria,
        nombre: nombre,
        descripcion: descripcion,
        precio: precio,
        unidadMedida: unidadMedida,
        productor: productor,
        municipio: municipio,
        destacado: destacado,
        fotoPath: fotoPath,
      ),
    );
  }

  static void actualizar(Producto productoEditado) {
    final index = _items.indexWhere((p) => p.id == productoEditado.id);
    if (index != -1) {
      _items[index] = productoEditado;
    }
  }

  static void eliminar(int id) {
    _items.removeWhere((p) => p.id == id);
  }
}