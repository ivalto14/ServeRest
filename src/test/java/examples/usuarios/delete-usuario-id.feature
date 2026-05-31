Feature: DELETE /usuarios/{_id} - Eliminar Usuario

  Background:
    * url baseUrl

  Scenario: Eliminar usuario existente retorna 200 con mensaje de éxito
    * def creado = call read('classpath:examples/helpers/create-user.feature')

    Given path '/usuarios/' + creado.userId
    When method DELETE
    Then status 200
    And match response == { message: 'Registro excluído com sucesso' }

  Scenario: Verificar que el usuario no existe después de eliminarlo
    * def creado = call read('classpath:examples/helpers/create-user.feature')

    # Paso 1: Eliminar el usuario
    Given path '/usuarios/' + creado.userId
    When method DELETE
    Then status 200

    # Paso 2: Verificar que ya no se puede obtener
    Given path '/usuarios/' + creado.userId
    When method GET
    Then status 400
    And match response == { message: 'Usuário não encontrado' }

  Scenario: Eliminar con ID inexistente retorna 200 con mensaje informativo
    Given path '/usuarios/idNoExisteDel00001'
    When method DELETE
    Then status 200
    And match response == { message: 'Nenhum registro excluído' }
