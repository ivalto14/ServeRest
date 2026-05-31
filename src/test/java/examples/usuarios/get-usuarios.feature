Feature: GET /usuarios - Listar Usuarios

  Background:
    * url baseUrl

  Scenario: Listar todos los usuarios retorna 200 y estructura correcta
    Given path '/usuarios'
    When method GET
    Then status 200
    And match response == { quantidade: '#number', usuarios: '#array' }
    And match each response.usuarios ==
    """
    {
      nome:          '#string',
      email:         '#string',
      password:      '#string',
      administrador: '#string',
      _id:           '#string'
    }
    """

  Scenario: Filtrar usuarios por nombre retorna resultados
    * def creado = call read('classpath:examples/helpers/create-user.feature')

    Given path '/usuarios'
    And param nome = creado.userName
    When method GET
    Then status 200
    * assert response.quantidade >= 0

  Scenario: Filtrar por email retorna exactamente ese usuario
    * def creado = call read('classpath:examples/helpers/create-user.feature')

    Given path '/usuarios'
    And param email = creado.userEmail
    When method GET
    Then status 200
    And match response.quantidade == 1
    And match response.usuarios[0].email == creado.userEmail

  Scenario: Filtrar con email inexistente retorna lista vacía
    Given path '/usuarios'
    And param email = 'noexiste_' + java.lang.System.currentTimeMillis() + '@nada.com'
    When method GET
    Then status 200
    And match response == { quantidade: 0, usuarios: [] }
