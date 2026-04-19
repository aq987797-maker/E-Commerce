# Quick Start Guide - Multi-Vendor E-Commerce Platform

## Prerequisites
- Node.js v14 or higher
- MongoDB (local or MongoDB Atlas)
- npm or yarn

---

## 🚀 Backend Setup (5 minutes)

### Step 1: Navigate to backend
```bash
cd backend
```

### Step 2: Install dependencies
```bash
npm install
```

### Step 3: Create .env file
Create `backend/.env` with the following:
```
MONGO_URI=mongodb://localhost:27017/multivendor-ecommerce
JWT_SECRET=your_super_secret_jwt_key_12345
PORT=5000
CLOUDINARY_CLOUD_NAME=your_cloudinary_cloud_name
CLOUDINARY_API_KEY=your_cloudinary_api_key
CLOUDINARY_API_SECRET=your_cloudinary_api_secret
```

### Step 4: Start MongoDB
Open Command Prompt/Terminal and run:
```bash
mongod
```

### Step 5: Start the backend server
```bash
npm run dev
```

Backend will run on: **http://localhost:5000**

---

## 🎨 Frontend Setup (5 minutes)

### Step 1: In a new terminal, navigate to frontend
```bash
cd frontend
```

### Step 2: Install dependencies
```bash
npm install
```

### Step 3: Create .env file
Create `frontend/.env` with:
```
REACT_APP_API_URL=http://localhost:5000/api
```

### Step 4: Start the frontend
```bash
npm start
```

Frontend will open on: **http://localhost:3000**

---

## 🧪 Testing the Application

### Create Test Accounts

#### 1. Buyer Account
- Go to http://localhost:3000/register
- Fill in details
- Select role: **Buyer**
- Register and login

#### 2. Seller Account
- Go to http://localhost:3000/register
- Fill in details
- Select role: **Seller**
- Register and login
- Go to `/seller/dashboard` to add products

#### 3. Admin Account
- Register as a user first
- Manually update role to "admin" in MongoDB:
  ```js
  db.users.updateOne({email: "admin@test.com"}, {$set: {role: "admin"}})
  ```
- Login to access `/admin/panel`

### Test Workflows

**Buyer Flow:**
1. Browse products on home page
2. Click on product to view details
3. Add product to cart
4. Go to cart, adjust quantities
5. Click "Proceed to Checkout"
6. Fill shipping details and place order
7. View orders in /orders

**Seller Flow:**
1. Go to /seller/dashboard
2. Click "Add New Product"
3. Fill product details and submit
4. View products in dashboard
5. See orders from buyers in /seller/orders
6. Update profile in /seller/profile

**Admin Flow:**
1. Go to /admin/panel
2. View dashboard statistics
3. Manage users in /admin/users
4. Approve/Reject sellers in /admin/sellers
5. Manage categories in /admin/categories
6. View all orders in /admin/orders

---

## 📁 Project Structure

```
multivendor-ecommerce/
├── backend/
│   ├── config/              # Database & Cloudinary config
│   ├── controllers/         # Business logic
│   ├── middleware/          # Auth & role middleware
│   ├── models/              # MongoDB schemas
│   ├── routes/              # API endpoints
│   ├── server.js            # Main server file
│   ├── package.json         # Dependencies
│   └── .env.example         # Environment template
│
├── frontend/
│   ├── src/
│   │   ├── api/             # Axios configuration
│   │   ├── components/      # Reusable components
│   │   ├── context/         # Auth & Cart contexts
│   │   ├── pages/           # Page components
│   │   │   ├── admin/       # Admin pages
│   │   │   ├── seller/      # Seller pages
│   │   │   ├── buyer/       # Buyer pages
│   │   │   └── common/      # Common pages
│   │   ├── App.js           # Main app
│   │   ├── index.js         # Entry point
│   │   └── index.css        # Global styles
│   ├── package.json         # Dependencies
│   ├── tailwind.config.js   # Tailwind config
│   ├── postcss.config.js    # PostCSS config
│   └── .env.example         # Environment template
│
├── README.md                # Full documentation
├── SETUP.md                 # Setup instructions
└── COMPLETION_STATUS.md     # What's completed
```

---

## 🔗 API Endpoints Summary

### Authentication
- `POST /api/auth/register` - Register user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user

### Products
- `GET /api/products` - List all products
- `GET /api/products/:id` - Get product details
- `GET /api/products/search?query=...` - Search products
- `GET /api/products/categories` - Get all categories

### Seller
- `POST /api/seller/products` - Add product
- `GET /api/seller/products` - Get seller's products
- `PUT /api/seller/products/:id` - Update product
- `DELETE /api/seller/products/:id` - Delete product
- `GET /api/seller/profile` - Get profile
- `PUT /api/seller/profile` - Update profile

### Orders
- `POST /api/orders` - Create order
- `GET /api/orders/my-orders` - Get buyer's orders
- `GET /api/orders/:id` - Get order details
- `PUT /api/orders/:id/status` - Update order status
- `PUT /api/orders/:id/cancel` - Cancel order

### Admin
- `GET /api/admin/users` - Get all users
- `GET /api/admin/sellers/pending` - Get pending sellers
- `PUT /api/admin/sellers/:id/approve` - Approve seller
- `DELETE /api/admin/sellers/:id/reject` - Reject seller
- `POST /api/admin/categories` - Add category
- `GET /api/admin/categories` - Get categories
- `DELETE /api/admin/categories/:id` - Delete category
- `GET /api/admin/dashboard/stats` - Get dashboard stats
- `GET /api/admin/orders` - Get all orders

---

## 🐛 Troubleshooting

### Backend won't start
- Ensure MongoDB is running: `mongod`
- Check PORT 5000 is not in use
- Verify .env file exists and has MONGO_URI

### Frontend won't start
- Delete node_modules: `rm -rf node_modules`
- Reinstall: `npm install`
- Clear npm cache: `npm cache clean --force`

### Can't connect to backend
- Verify backend is running on 5000
- Check firewall isn't blocking port 5000
- Ensure REACT_APP_API_URL is correct in frontend/.env

### MongoDB connection error
- Check connection string in MONGO_URI
- If using Atlas, whitelist your IP
- Ensure MongoDB service is running

---

## 📚 Next Steps

1. ✅ Set up backend and frontend
2. ✅ Create test accounts
3. ✅ Test all workflows
4. 🔄 Optional: Integrate payment gateway (Stripe/PayPal)
5. 🔄 Optional: Add email notifications
6. 🔄 Optional: Deploy to production

---

## 🚀 Deployment (Optional)

### Backend (Heroku)
1. Install Heroku CLI
2. `heroku create your-app-name`
3. Set environment variables: `heroku config:set MONGO_URI=...`
4. `git push heroku main`

### Frontend (Vercel/Netlify)
1. Push to GitHub
2. Connect to Vercel/Netlify
3. Set REACT_APP_API_URL to backend URL
4. Deploy

---

## 📞 Support

For issues, check:
- Console errors (F12 in browser)
- Network tab for API errors
- Terminal output for backend errors
- MongoDB connection status

Good luck! 🎉
