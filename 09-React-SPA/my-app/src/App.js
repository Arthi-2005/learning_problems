import React, { useState, useEffect } from 'react';
import Header from './components/Header';
import UserList from './components/UserList';
import UserForm from './components/UserForm';
import UserDetail from './components/UserDetail';
import './App.css';

function App() {
  const [users, setUsers] = useState([]);
  const [selectedUser, setSelectedUser] = useState(null);
  const [showForm, setShowForm] = useState(false);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    fetchUsers();
  }, []);

  const fetchUsers = async () => {
    setLoading(true);
    try {
      const response = await fetch('https://jsonplaceholder.typicode.com/users');
      const data = await response.json();
      setUsers(data);
    } catch (error) {
      console.error('Error fetching users:', error);
    } finally {
      setLoading(false);
    }
  };

  const addUser = (user) => {
    const newUser = { ...user, id: users.length + 1 };
    setUsers([...users, newUser]);
    setShowForm(false);
  };

  const deleteUser = (id) => {
    setUsers(users.filter(user => user.id !== id));
    if (selectedUser && selectedUser.id === id) {
      setSelectedUser(null);
    }
  };

  return (
    <div className="app">
      <Header title="React SPA - User Management" />
      <main className="container">
        <div className="actions">
          <button className="btn btn-primary" onClick={() => setShowForm(!showForm)}>
            {showForm ? 'Cancel' : 'Add User'}
          </button>
          <button className="btn btn-secondary" onClick={fetchUsers}>
            Refresh
          </button>
        </div>

        {showForm && <UserForm onSubmit={addUser} />}

        <div className="content">
          <div className="sidebar">
            <UserList
              users={users}
              onSelect={setSelectedUser}
              selectedId={selectedUser?.id}
              onDelete={deleteUser}
              loading={loading}
            />
          </div>
          <div className="detail">
            <UserDetail user={selectedUser} />
          </div>
        </div>
      </main>
    </div>
  );
}

export default App;
