import React, { useEffect, useState } from 'react';
import Rooms from '../pages/Rooms';
import RestaurantMenu from '../pages/RestaurantMenu';
import WaterSpa from '../pages/WaterSpa';
import './UserDashboard.css';

function UserDashboard({ onLogout }) {
  const [activePage, setActivePage] = useState('bookRoom');
  const [userEmail, setUserEmail] = useState('');
  const [userName, setUserName] = useState('');
  const [isEditing, setIsEditing] = useState(false);
  const [editName, setEditName] = useState('');
  const [editEmail, setEditEmail] = useState('');

  // Booking history states
  const [bookings, setBookings] = useState([]);
  const [loadingBookings, setLoadingBookings] = useState(false);
  const [errorBookings, setErrorBookings] = useState(null);

  // Load logged-in user info
  useEffect(() => {
    const loggedInUser = JSON.parse(localStorage.getItem('loggedInUser')) || {};
    const name = loggedInUser.username || 'User';
    const email = loggedInUser.email || '';
    setUserName(name);
    setUserEmail(email);
  }, []);

  // Fetch booking history whenever email changes and user is on history page
  useEffect(() => {
    if (activePage !== 'history' || !userEmail) return;

    setLoadingBookings(true);
    setErrorBookings(null);

    fetch(`https://lasersitacasita-backend-production.up.railway.app/api/bookings/history?email=${encodeURIComponent(userEmail)}`)
      .then((res) => {
        if (!res.ok) throw new Error(`Server responded with ${res.status}`);
        return res.json();
      })
      .then((data) => {
        if (Array.isArray(data)) {
          setBookings(data);
        } else {
          setBookings([]);
          setErrorBookings('Unexpected data format from server.');
        }
      })
      .catch((err) => {
        console.error('Error fetching bookings:', err);
        setBookings([]);
        setErrorBookings('Failed to load booking history.');
      })
      .finally(() => setLoadingBookings(false));
  }, [activePage, userEmail]);

  // Page components
  const BookRoom = () => <Rooms name={userName} email={userEmail} />;
  const BookSpa = () => <WaterSpa />;
  const OrderFood = () => <RestaurantMenu />;

  const handleEditClick = () => {
    setEditName(userName);
    setEditEmail(userEmail);
    setIsEditing(true);
  };

  const handleSaveProfile = (e) => {
    e.preventDefault();
    setUserName(editName);
    setUserEmail(editEmail); // triggers booking history fetch
    setIsEditing(false);

    localStorage.setItem('loggedInUser', JSON.stringify({ username: editName, email: editEmail }));
    alert('Profile updated!');
  };

  const Profile = () => (
    <div className="profile-page">
      <h2>Your Profile</h2>
      {isEditing ? (
        <form onSubmit={handleSaveProfile} className="edit-profile-form">
          <div>
            <label>Name:</label>
            <input type="text" value={editName} onChange={(e) => setEditName(e.target.value)} required />
          </div>
          <div>
            <label>Email:</label>
            <input type="email" value={editEmail} onChange={(e) => setEditEmail(e.target.value)} />
          </div>
          <button type="submit">Save</button>
          <button type="button" onClick={() => setIsEditing(false)}>Cancel</button>
        </form>
      ) : (
        <>
          <p><strong>Name:</strong> {userName}</p>
          <p><strong>Email:</strong> {userEmail || 'Not set'}</p>
          <button onClick={handleEditClick}>✏️ Edit</button>
        </>
      )}
    </div>
  );

  const BookingHistory = () => {
    if (loadingBookings) return <p>Loading booking history...</p>;
    if (errorBookings) return <p className="error-message">{errorBookings}</p>;
    if (!bookings.length) return <p>No bookings found for your account.</p>;

    const sortedBookings = [...bookings].sort(
      (a, b) => new Date(b.startDate) - new Date(a.startDate)
    );

    return (
      <div className="booking-history">
        <h2>Your Booking History</h2>
        <ul>
          {sortedBookings.map((booking) => (
            <li key={booking.id} className="booking-item">
              <strong>{booking.itemName}</strong> <br />
              Start Date: {new Date(booking.startDate).toLocaleDateString()} <br />
              {booking.endDate && <>End Date: {new Date(booking.endDate).toLocaleDateString()} <br /></>}
              Status: {booking.status || 'Pending'}
            </li>
          ))}
        </ul>
      </div>
    );
  };

  const renderContent = () => {
    switch (activePage) {
      case 'bookRoom': return <BookRoom />;
      case 'bookSpa': return <BookSpa />;
      case 'orderFood': return <OrderFood />;
      case 'profile': return <Profile />;
      case 'history': return <BookingHistory />;
      default: return <BookRoom />;
    }
  };

  return (
    <div className="user-dashboard">
      <aside className="sidebar">
        <h2>Welcome, {userName}!</h2>
        <nav>
          <ul>
            <li className={activePage === 'bookRoom' ? 'active' : ''} onClick={() => setActivePage('bookRoom')}>Book a Room</li>
            <li className={activePage === 'bookSpa' ? 'active' : ''} onClick={() => setActivePage('bookSpa')}>Book a Spa</li>
            <li className={activePage === 'orderFood' ? 'active' : ''} onClick={() => setActivePage('orderFood')}>Order Food</li>
            <li className={activePage === 'history' ? 'active' : ''} onClick={() => setActivePage('history')}>Booking History</li>
            <li className={activePage === 'profile' ? 'active' : ''} onClick={() => setActivePage('profile')}>Profile</li>
            <li onClick={() => { if(window.confirm('Are you sure you want to logout?')) onLogout(); }} style={{ cursor: 'pointer', color: 'red' }}>Logout</li>
          </ul>
        </nav>
      </aside>
      <main className="main-content">{renderContent()}</main>
    </div>
  );
}

export default UserDashboard;
