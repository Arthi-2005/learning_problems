# Module 14: Agile Methodology

## Exercise: Create User Stories & Sprint Plan

### 1. User Story Example (INVEST Principle)
```gherkin
Title: User Login
As a: registered user
I want: to log into the application
So that: I can access my dashboard

Acceptance Criteria (Given-When-Then):
Scenario: Successful login
  Given I am on the login page
  When I enter valid credentials
  And click "Login"
  Then I should be redirected to my dashboard

Scenario: Failed login
  Given I am on the login page
  When I enter invalid credentials
  Then I should see an error message "Invalid username or password"
```

### 2. Sprint Planning Exercise

**Sprint Goal:** Implement user authentication module

| Story | Points | Status |
|-------|--------|--------|
| User Registration | 5 | To Do |
| User Login | 3 | In Progress |
| Password Reset | 3 | To Do |
| Profile Page | 5 | To Do |
| **Total** | **16** | |

**Velocity:** 20 story points per sprint (based on last 3 sprints)

### 3. Scrum Ceremonies
| Ceremony | Frequency | Duration |
|----------|-----------|----------|
| Sprint Planning | Start of sprint | 2 hours |
| Daily Stand-up | Every day | 15 mins |
| Sprint Review | End of sprint | 1 hour |
| Sprint Retrospective | After review | 1 hour |

### 4. Definition of Done Checklist
- [ ] Code written and reviewed
- [ ] Unit tests passing (>80% coverage)
- [ ] Integration tests passing
- [ ] Acceptance criteria met
- [ ] No SonarQube blocker issues
- [ ] Documentation updated
- [ ] Deployed to staging
