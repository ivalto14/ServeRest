Feature: POST /usuarios - Registrar Usuario

  Background:
    * url baseUrl

  Scenario: Registrar usuario administrador con datos válidos
    * def payload = call read('classpath:examples/helpers/test-data.js')
    Given path '/usuarios'
    And request payload
    When method POST
    Then status 201
    And match response == { message: 'Cadastro realizado com sucesso', _id: '#string' }

  Scenario: Registrar usuario sin permisos de administrador
    * def payload = call read('classpath:examples/helpers/test-data.js')
    * set payload.administrador = 'false'
    Given path '/usuarios'
    And request payload
    When method POST
    Then status 201
    And match response._id == '#string'

  Scenario: No se puede registrar un email duplicado
    * def creado = call read('classpath:examples/helpers/create-user.feature')
    * def payload = call read('classpath:examples/helpers/test-data.js')
    * set payload.email = creado.userEmail

    Given path '/usuarios'
    And request payload
    When method POST
    Then status 400
    And match response == { message: 'Este email já está sendo usado' }

  Scenario: Registrar sin campo nombre retorna error 400
    Given path '/usuarios'
    And request { email: 'sin_nombre@qa.com', password: 'Clave@123', administrador: 'true' }
    When method POST
    Then status 400
    And match response.nome == '#string'

  Scenario: Registrar sin campo email retorna error 400
    Given path '/usuarios'
    And request { nome: 'Sin Email', password: 'Clave@123', administrador: 'true' }
    When method POST
    Then status 400
    And match response.email == '#string'

  Scenario: Registrar con formato de email inválido retorna error 400
    Given path '/usuarios'
    And request { nome: 'Email Invalido', email: 'email-invalido', password: 'Clave@123', administrador: 'true' }
    When method POST
    Then status 400
    And match response.email == '#string'

  Scenario: Registrar sin campo password retorna error 400
    Given path '/usuarios'
    And request { nome: 'Sin Password', email: 'sinpassword@qa.com', administrador: 'true' }
    When method POST
    Then status 400
    And match response.password == '#string'

  Scenario: Enviar body vacío retorna error 400 con todos los campos requeridos
    Given path '/usuarios'
    And request {}
    When method POST
    Then status 400
    And match response.nome == '#string'
    And match response.email == '#string'
    And match response.password == '#string'
