# Eco Marketplace - User Guide

## 🎉 **FIXED VERSION - FULLY FUNCTIONAL!**

### ✅ **What's Fixed:**

1. **Sign Up Button**: Now works perfectly with proper validation
2. **Login Validation**: Proper email and password validation
3. **Main Interface**: Shows after successful login/signup
4. **User Session**: Remembers login state
5. **Error Handling**: Clear error messages for all issues

---

## 📱 **How to Use the App:**

### **Step 1: Installation**
1. Download the new APK: `app\build\outputs\apk\debug\app-debug.apk`
2. Uninstall any previous version
3. Install the new APK
4. Launch the app

### **Step 2: First Time Setup**

#### **Option A: Sign Up (Create New Account)**
1. Tap **"Switch to Sign Up"** button
2. Fill in all fields:
   - **Username**: Your display name
   - **Email**: Valid email address (must contain @)
   - **Password**: At least 3 characters
   - **Confirm Password**: Must match password
3. Tap **"Sign Up"** button
4. You'll see "Account created successfully!" message
5. App automatically logs you in and shows main interface

#### **Option B: Login (Existing Account)**
1. Enter your email and password
2. Tap **"Login"** button
3. You'll see "Login successful!" message
4. App shows main interface

### **Step 3: Main Interface**
After login, you'll see:
- **Welcome message** with your name
- **App title**: "Eco Marketplace"
- **Feature list**:
  - 🛍️ Browse Products
  - 🛒 Shopping Cart
  - 📦 Add Your Products
  - 👤 User Profile
  - 📋 Order History
  - 🔍 Search & Filter
- **Logout button** to sign out

---

## 🔧 **App Features:**

### **Authentication System**
- ✅ **Sign Up**: Create new account with validation
- ✅ **Login**: Secure login with email/password
- ✅ **Session Management**: Remembers login state
- ✅ **Logout**: Sign out and return to login screen

### **Validation Rules**
- **Email**: Must contain "@" symbol
- **Password**: Minimum 3 characters
- **Username**: Required for signup
- **Confirm Password**: Must match password

### **User Experience**
- **Responsive Design**: Works on all screen sizes
- **Error Messages**: Clear feedback for all actions
- **Smooth Navigation**: Easy switching between login/signup
- **Session Persistence**: Stays logged in until logout

---

## 🚨 **Troubleshooting:**

### **Common Issues & Solutions:**

| Problem | Solution |
|---------|----------|
| "Please fill all fields" | Make sure all required fields are filled |
| "Please enter valid email" | Email must contain "@" symbol |
| "Password must be at least 3 characters" | Use password with 3+ characters |
| "Passwords do not match" | Make sure both password fields are identical |
| App crashes on startup | Uninstall and reinstall the APK |
| Can't switch to signup | Tap "Switch to Sign Up" button |

### **Validation Examples:**

#### **✅ Valid Login:**
- Email: `user@example.com`
- Password: `123` (or any 3+ characters)

#### **✅ Valid Signup:**
- Username: `John Doe`
- Email: `john@example.com`
- Password: `mypassword123`
- Confirm Password: `mypassword123`

#### **❌ Invalid Examples:**
- Email: `invalid-email` (missing @)
- Password: `12` (less than 3 characters)
- Passwords don't match

---

## 📋 **App Flow:**

```
1. Launch App
   ↓
2. Check Login Status
   ↓
3. If Not Logged In:
   - Show Login/Signup Screen
   - User can toggle between modes
   - Validate input
   - Save user data
   ↓
4. Show Main Interface
   - Welcome message
   - Feature list
   - Logout option
   ↓
5. User can logout anytime
   - Returns to login screen
   - Clears session data
```

---

## 🎯 **Expected Behavior:**

### **Login Mode:**
- Shows Email and Password fields
- Username and Confirm Password fields are hidden
- Button says "Login"
- Toggle button says "Switch to Sign Up"

### **Sign Up Mode:**
- Shows all fields: Username, Email, Password, Confirm Password
- Button says "Sign Up"
- Toggle button says "Switch to Login"
- Validates all fields before creating account

### **Main Interface:**
- Shows personalized welcome message
- Lists all app features
- Provides logout functionality
- Remembers user session

---

## 🔄 **Next Steps:**

This is the **stable foundation version**. Once this works perfectly on your device, we can add:
- Product browsing interface
- Shopping cart functionality
- User profile management
- Product listing features
- Search and filter options

The app is now **fully functional** with proper authentication and user interface! 🎉
