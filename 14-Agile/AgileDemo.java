import java.util.*;

// Demonstrates Agile/Scrum workflow with Java code simulation
public class AgileDemo {

    static class UserStory {
        String id, title, criteria, status;

        UserStory(String id, String title, String criteria) {
            this.id = id; this.title = title; this.criteria = criteria;
            this.status = "TODO";
        }
    }

    static class Sprint {
        int number;
        List<UserStory> backlog = new ArrayList<>();
        List<String> standups = new ArrayList<>();

        Sprint(int num) { this.number = num; }

        void addStory(UserStory s) { backlog.add(s); }

        void planning() {
            System.out.println("  Sprint " + number + " Planning:");
            for (var s : backlog)
                System.out.println("    " + s.id + ": " + s.title + " [" + s.status + "]");
            int pts = backlog.size() * 3;
            System.out.println("  Velocity: " + pts + " story points\n");
        }

        void dailyStandup(int day) {
            standups.add("Day " + day);
            System.out.println("  --- Daily Standup (Day " + day + ") ---");
            System.out.println("  Dev1: Implemented login form [DONE]");
            System.out.println("  Dev2: Working on validation [IN PROGRESS]");
            System.out.println("  Dev3: No blockers\n");
        }

        void review() {
            int done = 0;
            for (var s : backlog) if (s.status.equals("DONE")) done++;
            System.out.println("  Sprint " + number + " Review: " + done + "/" + backlog.size() + " completed\n");
        }

        void retrospective() {
            System.out.println("  --- Retrospective ---");
            System.out.println("  What went well: Team collaboration");
            System.out.println("  Improve: Better estimates");
            System.out.println("  Action: Use planning poker next sprint\n");
        }
    }

    public static void main(String[] args) {
        System.out.println("=== Agile/Scrum - Sprint Simulation ===\n");

        // Product Backlog
        var stories = new UserStory[] {
            new UserStory("US-1", "User Login", "Given valid credentials, when user submits, then redirect to dashboard"),
            new UserStory("US-2", "Password Reset", "Given registered email, when user requests reset, then send email"),
            new UserStory("US-3", "User Profile", "Given logged in user, when viewing profile, then show details"),
        };

        System.out.println("1. PRODUCT BACKLOG");
        for (var s : stories)
            System.out.println("  " + s.id + ": " + s.title);
        System.out.println("  Acceptance: " + stories[0].criteria + "\n");

        // Sprint 1
        var sprint = new Sprint(1);
        sprint.addStory(stories[0]);
        sprint.addStory(stories[1]);

        System.out.println("2. SPRINT PLANNING");
        sprint.planning();

        System.out.println("3. SPRINT EXECUTION (2 weeks)");
        sprint.dailyStandup(1);
        sprint.dailyStandup(5);
        stories[0].status = "DONE";
        sprint.dailyStandup(10);
        stories[1].status = "DONE";

        System.out.println("4. SPRINT REVIEW");
        sprint.review();

        System.out.println("5. RETROSPECTIVE");
        sprint.retrospective();

        System.out.println("6. SCRUM BOARD (final state)");
        System.out.println("  TODO: US-3 User Profile");
        System.out.println("  IN PROGRESS: -");
        System.out.println("  DONE: US-1 User Login, US-2 Password Reset");
    }
}
