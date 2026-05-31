Feature: GET /usuarios/{_id} - Buscar Usuario por ID

  Background:
    * url baseUrl

  Scenario: Obtener usuario existente por ID retorna 200 y datos correctos
    * def creado = call read('classpath:examples/helpers/create-user.feature')

    Given path '/usuarios/' + creado.userId
    When method GET
    Then status 200
    And match response ==
    """
    {
      nome:          '#string',
      email:         '#string',
      password:      '#string',
      administrador: '#string',
      _id:           '#string'
    }
    """
    And match response._id   == creado.userId
    And match response.email == creado.userEmail

  Scenario: Buscar con ID de formato inválido retorna 400 con mensaje de validación
    Given path '/usuarios/id_invalido_corto'
    When method GET
    Then status 400
    And match response == { id: '#string' }

  Scenario: Buscar con ID válido pero inexistente retorna 400 con mensaje de no encontrado
    # El ID debe tener exactamente 16 caracteres alfanuméricos
    Given path '/usuarios/idValidoNoExist1'
    When method GET
    Then status 400
    And match response == { message: 'Usuário não encontrado' }
