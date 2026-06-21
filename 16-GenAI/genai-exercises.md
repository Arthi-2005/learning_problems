# Module 16: Gen AI Fundamentals & GitHub Copilot

## Exercise: Prompt Engineering with GitHub Copilot

### 1. Prompt Engineering Techniques

**Zero-shot Prompting:**
```
Write a Java method to find the factorial of a number
```

**Few-shot Prompting:**
```
Examples:
- Input: [1,2,3,4,5] -> Output: [2,4] (even numbers)
- Input: [10,15,20,25] -> Output: [20]

Task: Write a function that filters even numbers from an array
```

**Chain-of-Thought Prompting:**
```
Q: If a train travels 60 miles per hour for 2.5 hours, how far does it go?
A: Distance = Speed x Time = 60 x 2.5 = 150 miles
Q: If a car travels 70 miles per hour for 3 hours, how far does it go?
```

### 2. GitHub Copilot Exercise

```java
// Task: Copilot will suggest completions
// Type this comment and let Copilot generate:

// 1. Method to reverse a string
// 2. Method to check if a string is palindrome
// 3. Method to find the nth Fibonacci number
// 4. Method to sort an array using bubble sort

// Example - Copilot will fill in:
public class CopilotDemo {
    // reverse a string
    public String reverse(String str) {
        // Copilot suggests: return new StringBuilder(str).reverse().toString();
    }
    
    // check palindrome
    
    // find fibonacci
}
```

### 3. Ethical Considerations
- Always review AI-generated code for security vulnerabilities
- Don't expose sensitive data in prompts
- Verify license compatibility of generated code
- AI is an assistant - you are responsible for the code

### 4. Copilot Features Checklist
- [ ] Code completions (Tab to accept)
- [ ] Generate code from comments
- [ ] Generate test cases
- [ ] Refactor existing code
- [ ] Generate documentation
- [ ] Explain code
