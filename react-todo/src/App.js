import './App.css';
import { useState } from 'react';

function App() {
  const [todo, setTodo] = useState("")
  const [tasks, setTasks] = useState([])

  const addTodo = () => {
    setTasks([...tasks, todo]);
    setTodo("");
  }

  return (
    <div className="App">
      <h1>ToDo Application</h1>
      <div>
        <input type="text" value={todo} onChange={(e) => setTodo(e.target.value)} />
        <button onClick={addTodo}>+ Add</button>
      </div>
      <div>
        <ul>
          {tasks.map((task, index) => (
            <li key={index}>{task}</li>
          ))}
        </ul>
      </div>
    </div>
  );
}

export default App;
