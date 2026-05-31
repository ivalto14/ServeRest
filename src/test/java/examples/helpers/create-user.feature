@ignore
Feature: Helper - Crear usuario y retornar su _id

  Scenario: crear usuario de prueba
    * def payload = call read('classpath:examples/helpers/test-data.js')
    Given url baseUrl + '/usuarios'
    And request payload
    When method POST
    Then status 201
    * def userId   = response._id
    * def userEmail    = payload.email
    * def userPassword = payload.password
    * def userName     = payload.nome
