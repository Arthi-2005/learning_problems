/* Git = Version Control System
   Track changes, collaborate with team */

public class GitDemo {
    public static void main(String[] args) {
        System.out.println("=== Git Commands ===");
        System.out.println();
        System.out.println("Setup:");
        System.out.println("  git init                          # Start repo");
        System.out.println("  git clone <url>                   # Copy remote repo");
        System.out.println();
        System.out.println("Daily workflow:");
        System.out.println("  git checkout -b feature/login     # Create branch");
        System.out.println("  git add .                         # Stage changes");
        System.out.println("  git commit -m 'Add login form'    # Save changes");
        System.out.println("  git push origin feature/login     # Upload");
        System.out.println("  git pull                          # Get latest");
        System.out.println();
        System.out.println("Merge:");
        System.out.println("  git checkout main                 # Switch to main");
        System.out.println("  git merge feature/login           # Merge branch");
        System.out.println("  git branch -d feature/login       # Delete branch");
        System.out.println();
        System.out.println("Undo:");
        System.out.println("  git reset HEAD~1                  # Undo last commit");
        System.out.println("  git stash                         # Save & clean");
    }
}