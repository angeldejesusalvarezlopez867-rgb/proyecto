class Sesion {
  static bool _esProductor = false;
  static String usuarioActual = '';

  static bool get esProductor => _esProductor;

  static void iniciarProductor(String usuario) {
    _esProductor = true;
    usuarioActual = usuario;
  }

  static void cerrarSesion() {
    _esProductor = false;
    usuarioActual = '';
  }
}
