import java.util.Arrays;
import java.util.List;

// Demonstrates prompt engineering techniques with Java code
public class GenAIDemo {

    // Simulates an AI response given a prompt
    static String askAI(String prompt) {
        System.out.println("  [PROMPT]: " + prompt);
        String resp;
        if (prompt.startsWith("zero-shot"))
            resp = "  [AI]: Positive (model guessed correctly without examples)";
        else if (prompt.startsWith("few-shot"))
            resp = "  [AI]: Negative (model learned from examples)";
        else if (prompt.contains("step by step") || prompt.contains("chain-of-thought"))
            resp = "  [AI]: Step 1: Extract '24h' -> 24 hours. Step 2: '3x' -> 3 times. Step 3: 24 / 3 = 8 hours. Answer: 8";
        else if (prompt.contains("code"))
            resp = "  [AI]: public int factorial(int n) {\n        if (n <= 1) return 1;\n        return n * factorial(n - 1);\n    }";
        else
            resp = "  [AI]: I don't understand the request.";
        return resp;
    }

    // 1. Zero-Shot Prompting = Ask directly without examples
    static void zeroShot() {
        System.out.println("=== 1. Zero-Shot Prompting ===");
        System.out.println("Goal: Classify sentiment WITHOUT any examples\n");
        String r = askAI("zero-shot: Classify sentiment: 'Product arrived late but quality is good' -> Positive, Negative, Neutral");
        System.out.println(r);
        System.out.println("\nWhy it works: LLM already knows sentiment from training data\n");
    }

    // 2. Few-Shot Prompting = Give 2-3 examples first
    static void fewShot() {
        System.out.println("=== 2. Few-Shot Prompting ===");
        System.out.println("Goal: Classify sentiment WITH examples (better accuracy)\n");
        String prompt = "few-shot:\n" +
                        "Examples:\n" +
                        "  'Fast delivery' -> Positive\n" +
                        "  'Damaged product' -> Negative\n" +
                        "  'Average quality' -> Neutral\n" +
                        "Now classify: 'Battery drains quickly' -> ";
        String r = askAI(prompt);
        System.out.println(r);
        System.out.println("\nWhy better: Examples show the AI exactly what format you want\n");
    }

    // 3. Chain-of-Thought = Show reasoning step by step
    static void chainOfThought() {
        System.out.println("=== 3. Chain-of-Thought Prompting ===");
        System.out.println("Goal: Solve math by reasoning step by step\n");
        String prompt = "If a server processes 24 requests in 3 hours, " +
                        "how many per hour? Think step by step.\nchain-of-thought:";
        String r = askAI(prompt);
        System.out.println(r);
        System.out.println("\nWhy better: Forces logical reasoning, reduces errors\n");
    }

    // 4. Prompt for Code Generation
    static void codeGen() {
        System.out.println("=== 4. Code Generation Prompt ===");
        System.out.println("Goal: Generate Java code from natural language\n");
        String r = askAI("Write a Java method to calculate factorial recursively with memoization. code:");
        System.out.println(r);
        System.out.println("\nSpecific prompts produce better code than vague ones\n");
    }

    public static void main(String[] args) {
        System.out.println("=== Generative AI - Prompt Engineering Techniques ===\n");
        zeroShot();
        fewShot();
        chainOfThought();
        codeGen();
    }
}
