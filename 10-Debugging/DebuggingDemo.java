/* Debugging = Finding and fixing bugs
   Techniques: breakpoints, logging, stack traces */

public class DebuggingDemo {
    public static void main(String[] args) {
        System.out.println("=== Debugging Techniques ===");
        System.out.println();
        System.out.println("1. Print Debugging (quick & dirty):");
        System.out.println("   System.out.println('value = ' + x);");
        System.out.println();
        System.out.println("2. Breakpoints (IDE):");
        System.out.println("   - Set breakpoint (click line number)");
        System.out.println("   - Debug mode -> program pauses");
        System.out.println("   - Inspect variables, step through code");
        System.out.println();
        System.out.println("3. Logging (production):");
        System.out.println("   logger.debug('User logged in: {}', userId);");
        System.out.println("   Levels: TRACE, DEBUG, INFO, WARN, ERROR");
        System.out.println();
        System.out.println("4. Stack Trace:");
        System.out.println("   e.printStackTrace(); // Shows call chain");
        System.out.println("   Read bottom-to-top to find root cause");
    }
}