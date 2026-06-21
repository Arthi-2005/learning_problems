# Module 10: Application Debugging

## Exercise: Debugging React Apps

### 1. Chrome DevTools Setup
```javascript
// Add debugger statement
function App() {
  const [count, setCount] = useState(0);

  const handleClick = () => {
    debugger; // Chrome DevTools will pause here
    setCount(count + 1);
  };

  return <button onClick={handleClick}>Count: {count}</button>;
}
```

### 2. VS Code Debugging (launch.json)
```json
{
    "version": "0.2.0",
    "configurations": [
        {
            "type": "chrome",
            "request": "launch",
            "name": "Debug React",
            "url": "http://localhost:3000",
            "webRoot": "${workspaceFolder}/src"
        }
    ]
}
```

### 3. React DevTools
- Install React Developer Tools browser extension
- Inspect component tree and state/props
- Profile component re-renders

### 4. Common Debugging Techniques
```javascript
// Console logging
console.log('State value:', value);
console.table(users);
console.time('operation');
// ... code ...
console.timeEnd('operation');

// Error boundaries
class ErrorBoundary extends React.Component {
    componentDidCatch(error, info) {
        console.error('Error:', error);
        console.error('Info:', info);
    }
    render() { return this.props.children; }
}
```
