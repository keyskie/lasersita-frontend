import React, { useEffect, useState } from 'react';
import './RestaurantMenu.css';
import OrderForm from './OrderForm';

const RestaurantMenu = ({ onProceedToPayment }) => {
  const [menuItems, setMenuItems] = useState([]);
  const [loading, setLoading] = useState(true);
  const [showLoginPrompt, setShowLoginPrompt] = useState(false);
  const [searchTerm, setSearchTerm] = useState('');
  const [cart, setCart] = useState([]);
  const [showCartModal, setShowCartModal] = useState(false);
  const [showOrderForm, setShowOrderForm] = useState(false);
  const [message, setMessage] = useState('');
  const [showAddPrompt, setShowAddPrompt] = useState(false);
  const [selectedDish, setSelectedDish] = useState(null);

  // Receipt modal state
  const [showReceipt, setShowReceipt] = useState(false);
  const [lastOrder, setLastOrder] = useState(null);

  useEffect(() => {
    const fetchMenuItems = async () => {
      try {
        const res = await fetch('https://lasersitacasita-backend-production.up.railway.app/api/restaurantadmin');
        const data = await res.json();
        setMenuItems(data);
      } catch (error) {
        console.error('Failed to fetch menu items:', error);
      } finally {
        setLoading(false);
      }
    };
    fetchMenuItems();
  }, []);

  // Filter and group menu items by category
  const filteredMenu = menuItems.filter(item =>
    item.dish_name.toLowerCase().includes(searchTerm.toLowerCase()) ||
    (item.category && item.category.toLowerCase().includes(searchTerm.toLowerCase()))
  );

  const groupedItems = filteredMenu.reduce((groups, item) => {
    const category = item.category || 'Uncategorized';
    if (!groups[category]) groups[category] = [];
    groups[category].push(item);
    return groups;
  }, {});

  // Add to cart helpers
  const addDishToCart = (dish) => {
    setCart(prev => {
      const existing = prev.find(ci => ci.item.id === dish.id);
      if (existing) {
        return prev.map(ci =>
          ci.item.id === dish.id ? { ...ci, quantity: ci.quantity + 1 } : ci
        );
      } else {
        return [...prev, { item: dish, quantity: 1 }];
      }
    });
  };

  const handleAddToOrderClick = (item) => {
    const isLoggedIn = localStorage.getItem('user');
    if (!isLoggedIn) {
      setShowLoginPrompt(true);
      return;
    }
    setSelectedDish(item);
    setShowAddPrompt(true);
  };

  const handlePlaceOrderDirect = () => {
    addDishToCart(selectedDish);
    setShowAddPrompt(false);
    setShowOrderForm(true);
  };

  const handleAddToCartOnly = () => {
    addDishToCart(selectedDish);
    setShowAddPrompt(false);
  };

  const updateCartQuantity = (itemId, quantity) => {
    if (quantity < 1) return;
    setCart(cart.map(ci => ci.item.id === itemId ? { ...ci, quantity } : ci));
  };

  const removeFromCart = (itemId) => {
    setCart(cart.filter(ci => ci.item.id !== itemId));
  };

  const calculateTotalPrice = () => {
    return cart.reduce((total, ci) => total + (ci.item.price * ci.quantity), 0);
  };

  const handleSubmitOrder = async ({ guestName, roomNumber, paymentMethod }) => {
    if (!guestName || !roomNumber || !paymentMethod) {
      setMessage('Please fill all required fields.');
      return;
    }
    if (cart.length === 0) {
      setMessage('Your cart is empty.');
      return;
    }

    const orderPayload = {
      roomNumber,
      guestName,
      paymentMethod,
      items: cart.map(ci => ({
        menu_item_id: ci.item.id,
        quantity: ci.quantity,
      })),
    };

    try {
      const res = await fetch('https://lasersitacasita-backend-production.up.railway.app/api/orders', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(orderPayload),
      });

      const result = await res.json();

      if (res.ok) {
        setMessage('Order placed successfully!');
        setLastOrder({ ...orderPayload, total_price: calculateTotalPrice() });
        setCart([]);
        setShowCartModal(false);
        setShowOrderForm(false);
        setShowReceipt(true);
        if (onProceedToPayment) onProceedToPayment(orderPayload);
      } else {
        setMessage(result.message || 'Failed to place order.');
      }
    } catch (error) {
      console.error('Order submission error:', error);
      setMessage('Error submitting order.');
    }
  };

  // Helper: build correct image URL
  const getImageUrl = (imagePath) => {
    if (!imagePath) return null;
    return imagePath.startsWith("http")
      ? imagePath
      : `https://lasersitacasita-backend-production.up.railway.app${imagePath.startsWith("/") ? "" : "/"}${imagePath}`;
  };

  return (
    <div className="menu-container">
      <h1 className="menu-title">Lasersita Casita Fine Dining</h1>
      <div className="menu-header-image">
        <img src="/images/4.png" alt="Restaurant" />
      </div>
      <p className="menu-description">
        Indulge in the finest beachside dining experience...
      </p>

      <input
        type="text"
        placeholder="Search dishes or categories..."
        value={searchTerm}
        onChange={(e) => setSearchTerm(e.target.value)}
        className="menu-search"
      />

      <button
        className="view-cart-btn"
        onClick={() => {
          if (cart.length === 0) {
            alert('Your cart is empty.');
            return;
          }
          setShowCartModal(true);
        }}
      >
        View Cart ({cart.reduce((acc, ci) => acc + ci.quantity, 0)})
      </button>

      {loading ? (
        <p>Loading menu...</p>
      ) : filteredMenu.length === 0 ? (
        <p>No menu items found.</p>
      ) : (
        Object.keys(groupedItems).map(category => (
          <div key={category} className="menu-category">
            <h2 className="category-title">{category}</h2>
            <div className="menu-list">
              {groupedItems[category].map(item => (
                <div key={item.id} className="menu-card">
                  {item.image_urls && (
                    <div className="menu-card-image">
                      <img
                        src={getImageUrl(item.image_urls)}
                        alt={item.dish_name}
                        style={{ width: "120px", height: "90px", objectFit: "cover" }}
                        onError={(e) => {
                          e.target.src = "/images/placeholder.png"; // fallback image
                        }}
                      />
                    </div>
                  )}
                  <div className="menu-card-text">
                    <h3 className="menu-item-name">{item.dish_name}</h3>
                    <p className="menu-item-description">{item.description}</p>
                    <div className="menu-card-footer">
                      <span className="menu-price">₱{parseFloat(item.price).toFixed(2)}</span>
                      {item.availability ? (
                        <button
                          className="order-btn"
                          onClick={() => handleAddToOrderClick(item)}
                        >
                          Add to Order
                        </button>
                      ) : (
                        <button className="order-btn disabled" disabled>
                          Not Available
                        </button>
                      )}
                    </div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        ))
      )}

      {/* Login required modal */}
      {showLoginPrompt && (
        <div className="login-modal">
          <div className="login-modal-content">
            <h2>Login Required</h2>
            <p>You need to login to place an order.</p>
            <div className="modal-buttons">
              <button onClick={() => (window.location.href = '/login')} className="login-link-btn">
                Go to Login
              </button>
              <button onClick={() => setShowLoginPrompt(false)} className="cancel-btn">
                Cancel
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Add to order prompt modal */}
      {showAddPrompt && (
        <div className="login-modal">
          <div className="login-modal-content">
            <h3>What do you want to do?</h3>
            <p>Dish: <strong>{selectedDish?.dish_name}</strong></p>
            <div className="modal-buttons">
              <button onClick={handlePlaceOrderDirect} className="login-link-btn">Place Order Now</button>
              <button onClick={handleAddToCartOnly} className="login-link-btn">Add to Cart</button>
              <button onClick={() => setShowAddPrompt(false)} className="cancel-btn">Cancel</button>
            </div>
          </div>
        </div>
      )}

      {/* Cart modal */}
      {showCartModal && (
        <div className="login-modal">
          <div className="login-modal-content cart-modal-content">
            <h2>Your Order</h2>
            {cart.length === 0 ? (
              <p>Your order is empty.</p>
            ) : (
              <div className="cart-items">
                {cart.map(ci => (
                  <div key={ci.item.id} className="cart-item">
                    <h3>{ci.item.dish_name}</h3>
                    <label>Quantity:</label>
                    <input
                      type="number"
                      min="1"
                      value={ci.quantity}
                      onChange={e => updateCartQuantity(ci.item.id, parseInt(e.target.value))}
                    />
                    <button className="remove-btn" onClick={() => removeFromCart(ci.item.id)}>
                      Remove
                    </button>
                  </div>
                ))}
              </div>
            )}
            <div className="order-total">
              <strong>Total Price:</strong> ₱{calculateTotalPrice().toFixed(2)}
            </div>
            <div className="modal-buttons">
              <button onClick={() => { setShowCartModal(false); setShowOrderForm(true); }} className="login-link-btn">Place Order</button>
              <button onClick={() => setShowCartModal(false)} className="cancel-btn">Cancel</button>
            </div>
          </div>
        </div>
      )}

      {/* Order form modal */}
      {showOrderForm && (
        <div className="login-modal">
          <div className="login-modal-content">
            <OrderForm
              onSubmit={handleSubmitOrder}
              onCancel={() => { setShowOrderForm(false); setShowCartModal(true); }}
              cart={cart}
            />
          </div>
        </div>
      )}

      {/* Receipt modal */}
      {showReceipt && lastOrder && (
        <div className="login-modal">
          <div className="login-modal-content receipt-modal-content">
            <h2>Order Receipt</h2>
            <p><strong>Guest Name:</strong> {lastOrder.guestName}</p>
            <p><strong>Room Number:</strong> {lastOrder.roomNumber}</p>
            <div className="receipt-items">
              {lastOrder.items.map((order, idx) => {
                const menuItem = menuItems.find(item => item.id === order.menu_item_id);
                return (
                  <div key={idx} className="receipt-item">
                    <span>{menuItem ? menuItem.dish_name : 'Unknown Dish'}</span> x {order.quantity}
                    <span>₱{menuItem ? (menuItem.price * order.quantity).toFixed(2) : '0.00'}</span>
                  </div>
                );
              })}
            </div>
            <h3>Total: ₱{lastOrder.total_price.toFixed(2)}</h3>
            <button onClick={() => setShowReceipt(false)} className="confirm-btn">Close</button>
          </div>
        </div>
      )}

      {message && <p className="order-message">{message}</p>}
    </div>
  );
};

export default RestaurantMenu;
