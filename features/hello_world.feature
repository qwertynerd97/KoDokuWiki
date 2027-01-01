Feature: Hello World Display

  Scenario: Plugin displays Hello World message
    Given the DokuWiki plugin is initialized
    When the "Hello World" display is requested
    Then the response should contain "Hello World - DokuWiki Plugin"
