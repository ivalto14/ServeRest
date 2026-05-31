package examples.usuarios;

import com.intuit.karate.junit5.Karate;

class UsuariosRunner {

    @Karate.Test
    Karate testGetUsuarios() {
        return Karate.run("get-usuarios").relativeTo(getClass());
    }

    @Karate.Test
    Karate testPostUsuarios() {
        return Karate.run("post-usuarios").relativeTo(getClass());
    }

    @Karate.Test
    Karate testGetUsuarioId() {
        return Karate.run("get-usuario-id").relativeTo(getClass());
    }

    @Karate.Test
    Karate testPutUsuarioId() {
        return Karate.run("put-usuario-id").relativeTo(getClass());
    }

    @Karate.Test
    Karate testDeleteUsuarioId() {
        return Karate.run("delete-usuario-id").relativeTo(getClass());
    }

}
