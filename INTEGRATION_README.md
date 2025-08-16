# Thrillathon - Event Ticketing App

This is a full-stack event ticketing application with a Node.js backend and Flutter frontend.

## Backend (nodejscopy)

The backend is built with Node.js, Express, and MongoDB, featuring:
- User authentication (register/login)
- JWT token-based authorization
- Face image upload to AWS S3
- MongoDB data storage
- RESTful API endpoints

### Backend Setup

1. **Navigate to the backend directory:**
   ```bash
   cd nodejscopy
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Set up environment variables:**
   Create/update `.env` file in `src/config/config.env`:
   ```env
   NODE_ENV=development
   PORT=3000
   MONGO_URI=your_mongodb_connection_string
   jwtUserSecret=your_jwt_secret_key
   AWS_ACCESS_KEY_ID=your_aws_access_key
   AWS_SECRET_ACCESS_KEY=your_aws_secret_key
   AWS_REGION=ap-south-1
   ```

4. **Start the backend server:**
   ```bash
   npm start
   ```

   The server will run on `http://localhost:3000`

### API Endpoints

- `POST /api/user/register` - User registration
- `POST /api/user/login` - User login
- `GET /api/user` - Get user profile (requires auth)
- `POST /api/logout/logout` - User logout
- `POST /api/amplify/upload` - Upload face image to S3

## Frontend (Thrillathon)

The frontend is built with Flutter, featuring:
- User authentication UI
- Face image capture and upload
- Clean, modern UI design
- State management with GetX

### Frontend Setup

1. **Navigate to the frontend directory:**
   ```bash
   cd Thrillathon
   ```

2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

3. **Update API base URL (if needed):**
   Update the `baseUrl` in `lib/common/services/api_service.dart`

4. **Run the Flutter app:**
   ```bash
   flutter run
   ```

## Features Implemented

### Backend Features:
- ✅ User registration with username, email, password
- ✅ User login with JWT authentication
- ✅ Protected routes with JWT middleware
- ✅ Face image upload to AWS S3
- ✅ User logout functionality
- ✅ MongoDB integration for user data
- ✅ CORS configuration for Flutter app

### Frontend Features:
- ✅ User registration screen
- ✅ User login screen
- ✅ Face verification/upload screen
- ✅ API service integration
- ✅ Authentication state management
- ✅ Image picker (camera/gallery)
- ✅ Loading states and error handling
- ✅ Navigation flow

## Testing the Integration

1. **Start the backend server:**
   ```bash
   cd nodejscopy
   npm start
   ```

2. **Run the Flutter app:**
   ```bash
   cd Thrillathon
   flutter run
   ```

3. **Test the flow:**
   - Register a new account
   - Login with credentials
   - Upload a face image
   - Verify API calls in backend logs
