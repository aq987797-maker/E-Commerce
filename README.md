# Multi-Vendor E-Commerce Platform

A complete multi-vendor e-commerce platform with separate roles for Buyers, Sellers, and Admin.

## Features

- **User Authentication**: Register and login as Buyer, Seller, or Admin
- **Product Management**: Sellers can add, edit, and delete products
- **Shopping Cart**: Buyers can add products to cart and manage quantities
- **Order Management**: Track orders with status updates
- **Admin Panel**: Manage users, sellers, categories, and view statistics
- **Seller Dashboard**: Complete control over products and orders
- **Category Management**: Organize products by categories

## Project Structure

```
backend/
  ├── config/          # Database and Cloudinary config
  ├── controllers/     # Business logic for all routes
  ├── middleware/      # Authentication and role verification
  ├── models/          # MongoDB schemas
  ├── routes/          # API endpoints
  ├── server.js        # Main server file
  ├── package.json     # Dependencies
  └── .env.example     # Environment variables template

frontend/
  ├── src/
  │   ├── api/         # Axios configuration
  │   ├── components/  # Reusable components
  │   ├── context/     # Auth and Cart contexts
  │   ├── pages/       # Page components
  │   ├── App.js       # Main app component
  │   └── index.js     # Entry point
  ├── package.json     # Dependencies
  └── .env             # Environment variables
```

## Backend Setup

1. Navigate to backend folder:
   ```
   cd backend
   ```

2. Install dependencies:
   ```
   npm install
   ```

3. Create `.env` file with:
   ```
   MONGO_URI=mongodb://localhost:27017/multivendor-ecommerce
   JWT_SECRET=your_jwt_secret_key_here
   PORT=5000
   CLOUDINARY_CLOUD_NAME=your_cloudinary_name
   CLOUDINARY_API_KEY=your_api_key
   CLOUDINARY_API_SECRET=your_api_secret
   ```

4. Start the server:
   ```
   npm run dev
   ```

## Frontend Setup

1. Navigate to frontend folder:
   ```
   cd frontend
   ```

2. Install dependencies:
   ```
   npm install
   ```

3. Start the development server:
   ```
   npm start
   ```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (protected)

### Products
- `GET /api/products` - Get all products
- `GET /api/products/search` - Search products
- `GET /api/products/categories` - Get all categories
- `GET /api/products/:id` - Get product by ID

### Seller
- `POST /api/seller/products` - Add product (protected)
- `GET /api/seller/products` - Get seller's products (protected)
- `PUT /api/seller/products/:id` - Update product (protected)
- `DELETE /api/seller/products/:id` - Delete product (protected)
- `GET /api/seller/profile` - Get seller profile (protected)
- `PUT /api/seller/profile` - Update seller profile (protected)

### Orders
- `POST /api/orders` - Create order (protected)
- `GET /api/orders/my-orders` - Get buyer's orders (protected)
- `GET /api/orders/:id` - Get order details (protected)
- `PUT /api/orders/:id/status` - Update order status (protected)
- `PUT /api/orders/:id/cancel` - Cancel order (protected)

### Admin
- `GET /api/admin/users` - Get all users (protected)
- `GET /api/admin/sellers/pending` - Get pending sellers (protected)
- `PUT /api/admin/sellers/:id/approve` - Approve seller (protected)
- `DELETE /api/admin/sellers/:id/reject` - Reject seller (protected)
- `POST /api/admin/categories` - Add category (protected)
- `GET /api/admin/categories` - Get categories
- `DELETE /api/admin/categories/:id` - Delete category (protected)
- `GET /api/admin/dashboard/stats` - Get dashboard stats (protected)
- `GET /api/admin/orders` - Get all orders (protected)

## User Roles

- **Buyer**: Can browse products, add to cart, and place orders
- **Seller**: Can add products, manage inventory, and view orders
- **Admin**: Can manage users, categories, and view platform statistics

## Technologies Used

### Backend
- Node.js
- Express.js
- MongoDB with Mongoose
- JWT for authentication
- Bcryptjs for password hashing
- Cloudinary for image storage

### Frontend
- React.js
- React Router for navigation
- Axios for API calls
- Tailwind CSS for styling
- React Icons for UI icons

## Future Enhancements

- Payment gateway integration
- Email notifications
- Product ratings and reviews
- Advanced search and filtering
- Seller commission system
- Analytics and reporting
- Mobile app
- Wishlist functionality

## License

ISC
