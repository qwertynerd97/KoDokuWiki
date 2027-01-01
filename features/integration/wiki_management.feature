Feature: Wiki Source Management Integration

  Scenario: User adds a new wiki source via the UI
    Given the KoReader app is running and plugin is loaded
    When I navigate to the "DokuWiki" plugin menu
    And I enter a new wiki URL "https://example.wiki"
    And I click the "Add Source" button
    Then the wiki "example.wiki" should appear in the source list
    And I should see "Hello World" on the screen
