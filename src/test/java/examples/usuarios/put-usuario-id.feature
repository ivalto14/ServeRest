Feature: PUT /usuarios/{_id} - Actualizar Usuario

  Background:
    * url baseUrl

  Scenario: Actualizar todos los campos de un usuario existente
    * def creado  = call read('classpath:examples/helpers/create-user.feature')
    * def nuevoDato = call read('classpath:examples/helpers/test-data.js')

    Given path '/usuarios/' + creado.userId
    And request nuevoDato
    When method PUT
    Then status 200
    And match response == { message: 'Registro alterado com sucesso' }

  Scenario: Actualizar solo el nombre manteniendo el mismo email
    * def creado = call read('classpath:examples/helpers/create-user.feature')
    # FIX: construir el objeto con variables, no con literales de string
    * def updatePayload = { nome: 'Nombre Actualizado', email: '#(creado.userEmail)', password: '#(creado.userPassword)', administrador: 'true' }

    Given path '/usuarios/' + creado.userId
    And request updatePayload
    When method PUT
    Then status 200
    And match response.message == 'Registro alterado com sucesso'

  Scenario: Actualizar con email ya registrado en otro usuario retorna 400
    * def usuario1 = call read('classpath:examples/helpers/create-user.feature')
    * def usuario2 = call read('classpath:examples/helpers/create-user.feature')
    # FIX: construir el objeto con la variable interpolada correctamente
    * def conflictoPayload = { nome: 'Usuario Conflicto', email: '#(usuario1.userEmail)', password: 'Clave@123', administrador: 'true' }

    Given path '/usuarios/' + usuario2.userId
    And request conflictoPayload
    When method PUT
    Then status 400
    And match response == { message: 'Este email já está sendo usado' }

  Scenario: Actualizar con ID inexistente crea el usuario (upsert)
    * def payload = call read('classpath:examples/helpers/test-data.js')

    Given path '/usuarios/idInexistenteput1'
    And request payload
    When method PUT
    Then status 201
    And match response == { message: 'Cadastro realizado com sucesso', _id: '#string' }

  Scenario: Actualizar sin campo nombre retorna error 400
    * def creado = call read('classpath:examples/helpers/create-user.feature')

    Given path '/usuarios/' + creado.userId
    And request { email: '#(creado.userEmail)', password: 'Clave@123', administrador: 'true' }
    When method PUT
    Then status 400
    And match response.nome == '#string'

  Scenario: Actualizar con email con formato inválido retorna error 400
    * def creado = call read('classpath:examples/helpers/create-user.feature')

    Given path '/usuarios/' + creado.userId
    And request { nome: 'Email Malo', email: 'no-es-un-email', password: 'Clave@123', administrador: 'true' }
    When method PUT
    Then status 400
    And match response.email == '#string'
