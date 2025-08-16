# Multi-Step Registration Flow (4 Steps)

This implementation splits the registration process into 4 separate screens with data caching:

## Flow Overview

1. **Username Screen** (`/register/username`)
   - User enters username
   - Validates username format (letters, numbers, underscores only)
   - Saves to cache and navigates to email screen

2. **Email Screen** (`/register/email`)
   - User enters email
   - Validates email format
   - Shows cached username
   - Saves to cache and navigates to password screen

3. **Password Screen** (`/register/password`)
   - User enters password and confirmation
   - Shows cached username and email
   - Saves to cache and navigates to full name screen

4. **Full Name Screen** (`/register/fullname`)
   - User enters first name and last name
   - Shows cached username and email
   - Submits to registration API with all cached data
   - Clears cache on successful registration

## Key Features

### Data Caching
- All registration data is stored in local cache using `GetStorage`
- Data persists if user closes app and returns
- Automatically resumes from last completed step
- Cache is cleared after successful registration

### Progress Indicators
- Visual progress bar shows current step (1/2/3/4)
- Completed steps show checkmarks
- Back navigation preserves data

### Navigation
- Each screen can navigate back to previous step
- Data is preserved when navigating backwards
- Entry point (`/register`) automatically routes to appropriate step

### Validation
- Username: 3+ characters, alphanumeric + underscores only
- Email: Valid email format using GetUtils.isEmail()
- Password: 6+ characters minimum
- Confirm password: Must match password field
- First Name: 2+ characters, letters and spaces only
- Last Name: 2+ characters, letters and spaces only

## Files Structure

```
lib/features/authentication/
├── controllers/
│   ├── auth_controller.dart (existing - handles API calls)
│   └── registration_controller.dart (updated - handles 4-step flow)
└── screens/register/
    ├── passwordscreen.dart (modified - entry point, routes to step 1)
    ├── username_screen.dart (step 1)
    ├── email_screen.dart (step 2)
    ├── password_screen.dart (step 3)
    └── name.dart (step 4 - FullNameScreen)
```

## Routes Added

- `/register/username` - Username entry screen
- `/register/email` - Email entry screen  
- `/register/password` - Password entry screen
- `/register/fullname` - Full name entry and final registration

## Controllers

### RegistrationController
- Manages registration data caching for all 4 steps
- Handles step navigation (1→2→3→4)
- Coordinates with AuthController for API calls
- Manages loading states
- Stores: username, email, password, confirmPassword, firstName, lastName

### AuthController (existing)
- Handles actual API registration
- Manages authentication state
- Stores user session data

## Cache Data Structure

The following data is cached during registration:
- `reg_username` - User's chosen username
- `reg_email` - User's email address
- `reg_password` - User's password
- `reg_confirm_password` - Password confirmation
- `reg_first_name` - User's first name
- `reg_last_name` - User's last name
- `reg_current_step` - Current step (1-4)

## Usage

Users can start registration from `/register` and will be automatically routed to the appropriate step based on their progress. All data is cached so they can resume if they exit the app during registration.

The full name collected in step 4 provides better user identification for event tickets and face verification purposes.
