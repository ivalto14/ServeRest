function fn() {
  var timestamp = new Date().getTime();
  return {
    nome: 'Usuario Prueba ' + timestamp,
    email: 'usuario_' + timestamp + '@qa.com',
    password: 'Clave@123',
    administrador: 'true'
  };
}
