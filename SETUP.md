# Multi-Vendor E-Commerce Setup Guide

## Quick Start

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (Local or Atlas)
- npm or yarn

### Backend Installation

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Create .env file** (copy from .env.example)
   ```bash
   MONGO_URI=mongodb://localhost:27017/multivendor-ecommerce
   JWT_SECRET=your_secret_key_here
   PORT=5000
   CLOUDINARY_CLOUD_NAME=your_cloudinary_name
   CLOUDINARY_API_KEY=your_api_key
   CLOUDINARY_API_SECRET=your_api_secret
   ```

4. **Start the backend server**
   ```bash
   npm run dev
   ```
   Server will run on http://localhost:5000

### Frontend Installation

1. **Navigate to frontend directory**
   ```bash
   cd frontend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start the frontend**
   ```bash
   npm start
   ```
   Frontend will open on http://localhost:3000

## Database Setup

### MongoDB Local Setup
```bash
# Start MongoDB service
mongod

# In another terminal, connect to MongoDB
mongo
```

### MongoDB Atlas (Cloud)
1. Go to https://www.mongodb.com/cloud/atlas
2. Create an account
3. Create a cluster
4. Get connection string
5. Add to MONGO_URI in backend/.env

## Default Test Users

You can create test users by registering:
- Buyer: Register with role "buyer"
- Seller: Register with role "seller"
- Admin: Manually set role to "admin" in database (requires manual DB modification)

## Available Routes

### Frontend Routes
- `/` - Home page
- `/login` - Login page
- `/register` - Registration page
- `/cart` - Shopping cart
- `/seller/dashboard` - Seller dashboard (protected)
- `/seller/add-product` - Add product (protected)
- `/admin/panel` - Admin panel (protected)

## Troubleshooting

### Backend Issues
- **Port already in use**: Change PORT in .env
- **MongoDB connection error**: Check MONGO_URI and MongoDB service status
- **JWT errors**: Ensure JWT_SECRET is set in .env

### Frontend Issues
- **API connection error**: Check if backend is running on port 5000
- **CORS errors**: Verify CORS middleware in backend/server.js
- **Modules not found**: Run `npm install` again

## Features Implemented

✅ User Authentication (Register/Login)
✅ Role-based Access Control
✅ Product Management (CRUD)
✅ Shopping Cart
✅ Order Management
✅ Seller Dashboard
✅ Admin Dashboard
✅ Category Management
✅ Protected Routes

## Next Steps

1. Test all API endpoints using Postman or Insomnia
2. Create more seller and buyer test accounts
3. Implement payment gateway (Stripe, PayPal)
4. Add email notifications
5. Implement advanced search filters
6. Add product reviews and ratings

## Support

For issues or questions, refer to the README.md file or check the console for error messages.
