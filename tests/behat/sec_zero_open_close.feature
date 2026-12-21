@format @format_tiles @format_tiles_sec_zero_open_close @javascript
Feature: Section zero can be collapsed or expanded in tiles format
  In order to hide irrelevant material
  As a student
  I need to expand and collapse section zero

  Background:
    Given the following "users" exist:
      | username | firstname | lastname | email                |
      | student1 | Student   | 1        | student1@example.com |
    And the following "courses" exist:
      | fullname | shortname | format | coursedisplay | numsections |
      | Course 1 | C1        | tiles  | 0             | 5           |
    And the following "activities" exist:
      | activity | name                 | intro                       | course | idnumber | section |
      | assign   | Test assignment name | Test assignment description | C1     | assign1  | 0       |
      | forum    | Announcements Sec 0  | Test forum description      | C1     | forum1   | 0       |
      | book     | Test book name       | Test book description       | C1     | book1    | 1       |
      | book     | Test book name 2     | Test book 2 description     | C1     | book2    | 4       |
      | choice   | Test choice name     | Test choice description     | C1     | choice1  | 5       |
    And the following "course enrolments" exist:
      | user     | course | role    |
      | student1 | C1     | student |
    And the following config values are set as admin:
      | config                 | value    | plugin       |
      | usejavascriptnav       | 1        | format_tiles |
      | enablecompletion       | 1        | core         |
      | modalmodules           | page     | format_tiles |
      | modalresources         | pdf,html | format_tiles |
      | assumedatastoreconsent | 1        | format_tiles |
      | reopenlastsection      | 0        | format_tiles |

    And I log in as "student1"
    And I am on "Course 1" course homepage

  @javascript
  Scenario: Collapse section zero then expand it again
    And I wait "2" seconds
    And "#section-zero-container .buttonhidesec0.open[aria-expanded='true'][aria-controls='section-0']" "css_element" should be visible
    And I click on "#section-zero-container .buttonhidesec0" "css_element"
    And I wait "2" seconds
    And "#section-zero-container .buttonhidesec0.closed[aria-expanded='false'][aria-controls='section-0']" "css_element" should be visible
    And I should not see "Announcements Sec 0" in the "#section-0" "css_element"

    And I click on "#section-zero-container .buttonhidesec0" "css_element"
    And I wait "2" seconds
    And "#section-zero-container .buttonhidesec0.open[aria-expanded='true'][aria-controls='section-0']" "css_element" should be visible
    And I should see "Announcements Sec 0" in the "#section-0" "css_element"
    And I log out tiles

  @javascript
  Scenario: The section zero toggle reflects the current state after resizing
    Given I click on "Close course index" "button"
    And I wait "2" seconds
    And "#section-zero-container .buttonhidesec0.open[aria-expanded='true'][aria-controls='section-0']" "css_element" should be visible
    When I click on "#section-zero-container .buttonhidesec0" "css_element"
    And I wait "1" seconds
    And "#section-zero-container .buttonhidesec0.closed[aria-expanded='false'][aria-controls='section-0']" "css_element" should be visible
    And I should not see "Announcements Sec 0" in the "#section-0" "css_element"
    And I change the viewport size to "390x800" without runtime scaling
    Then "#section-zero-container .buttonhidesec0" "css_element" should appear before "#section-0" "css_element"
    And "#section-zero-container .buttonhidesec0.closed[aria-expanded='false'][aria-controls='section-0']" "css_element" should be visible
    And I should not see "Announcements Sec 0" in the "#section-0" "css_element"

    When I click on "#section-zero-container .buttonhidesec0" "css_element"
    And I wait "1" seconds
    And "#section-zero-container .buttonhidesec0.open[aria-expanded='true'][aria-controls='section-0']" "css_element" should be visible
    And I should see "Announcements Sec 0" in the "#section-0" "css_element"
    And I change the viewport size to "1200x800" without runtime scaling
    Then "#section-zero-container .buttonhidesec0.open[aria-expanded='true'][aria-controls='section-0']" "css_element" should be visible
    And I should see "Announcements Sec 0" in the "#section-0" "css_element"
    And I log out tiles

  # The menu exists only outside edit mode. Without tile fitting, the content column reaches under it at this width.
  @javascript
  Scenario: The controls menu opens when positioned section zero content reaches under it
    Given the following config values are set as admin:
      | config          | value | plugin       |
      | fittilestowidth | 0     | format_tiles |
    And section zero of course "Course 1" has a card in its summary in tiles format
    And I change the viewport size to "992x800" without runtime scaling
    When I am on "Course 1" course homepage
    Then I should see "Welcome to the course" in the "#section-0 .card" "css_element"
    And the Tiles controls button should not be covered
    And I click on "#section-zero-container .above-tiles-buttons [data-bs-toggle='dropdown']" "css_element"
    And "#section-zero-container .above-tiles-buttons .dropdown-menu" "css_element" should be visible
