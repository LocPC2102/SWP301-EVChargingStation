# 🏗️ FRONTEND ARCHITECTURE - EV CHARGING STATION

## 📊 SYSTEM ARCHITECTURE OVERVIEW

```
┌─────────────────────────────────────────────────────────────────────┐
│                         EV CHARGING STATION                          │
│                          Frontend System                             │
└─────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                          CLIENT LAYER                                │
├─────────────────────────────────────────────────────────────────────┤
│  Browser (Chrome, Firefox, Safari, Edge)                            │
│  - HTML5 Rendering Engine                                           │
│  - CSS3 Styling Engine                                              │
│  - JavaScript V8 Engine                                             │
│  - LocalStorage / SessionStorage                                    │
└─────────────────────────────────────────────────────────────────────┘
                              ↓ ↑
┌─────────────────────────────────────────────────────────────────────┐
│                      PRESENTATION LAYER                              │
├─────────────────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌──────────────┐  ┌─────────────┐               │
│  │  index.html │  │  map.jsp     │  │ index-2.jsp │               │
│  │  (Login)    │  │  (Map View)  │  │ (Homepage)  │               │
│  └─────────────┘  └──────────────┘  └─────────────┘               │
│                                                                      │
│  ┌─────────────┐  ┌──────────────┐  ┌─────────────┐               │
│  │ profile.jsp │  │ dashboard.jsp│  │  admin.jsp  │               │
│  └─────────────┘  └──────────────┘  └─────────────┘               │
└─────────────────────────────────────────────────────────────────────┘
                              ↓ ↑
┌─────────────────────────────────────────────────────────────────────┐
│                        STYLING LAYER                                 │
├─────────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Global Styles                                              │   │
│  │  - styles.css (1327 lines)                                  │   │
│  │  - bootstrap.min.css                                        │   │
│  │  - style.css (theme)                                        │   │
│  │  - responsive.css                                           │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Component Styles                                           │   │
│  │  - Toast notifications                                      │   │
│  │  - Form inputs                                              │   │
│  │  - Buttons                                                  │   │
│  │  - Modals                                                   │   │
│  │  - Cards                                                    │   │
│  └─────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────┘
                              ↓ ↑
┌─────────────────────────────────────────────────────────────────────┐
│                         LOGIC LAYER                                  │
├─────────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  script.js (1031 lines)                                     │   │
│  │  ├── ToastManager Class                                     │   │
│  │  ├── Form Switching Logic                                   │   │
│  │  ├── Password Toggle                                        │   │
│  │  ├── OTP Handler                                            │   │
│  │  ├── reCAPTCHA Integration                                  │   │
│  │  ├── Form Validation                                        │   │
│  │  ├── AJAX Requests                                          │   │
│  │  └── Event Listeners                                        │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Map Logic (Leaflet.js)                                     │   │
│  │  ├── Map Initialization                                     │   │
│  │  ├── Marker Management                                      │   │
│  │  ├── Search & Filter                                        │   │
│  │  ├── Station Selection                                      │   │
│  │  └── Route Navigation                                       │   │
│  └─────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────┘
                              ↓ ↑
┌─────────────────────────────────────────────────────────────────────┐
│                      EXTERNAL SERVICES                               │
├─────────────────────────────────────────────────────────────────────┤
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐             │
│  │  reCAPTCHA   │  │  Google Maps │  │   Leaflet    │             │
│  │     API      │  │   Geocoding  │  │   Tile API   │             │
│  └──────────────┘  └──────────────┘  └──────────────┘             │
│                                                                      │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐             │
│  │   Boxicons   │  │  Font Awesome│  │   CDN Assets │             │
│  └──────────────┘  └──────────────┘  └──────────────┘             │
└─────────────────────────────────────────────────────────────────────┘
                              ↓ ↑
┌─────────────────────────────────────────────────────────────────────┐
│                        BACKEND LAYER                                 │
├─────────────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Java Servlets                                              │   │
│  │  - MainController                                           │   │
│  │  - AuthController                                           │   │
│  │  - StationController                                        │   │
│  │  - BookingController                                        │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Database (MySQL/PostgreSQL)                                │   │
│  │  - Users Table                                              │   │
│  │  - Stations Table                                           │   │
│  │  - Bookings Table                                           │   │
│  │  - Reviews Table                                            │   │
│  └─────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 🔄 USER FLOW DIAGRAMS

### 1. Authentication Flow

```
START
  │
  ├─→ User visits index.html
  │
  ├─→ Choose Login or Register?
  │    │
  │    ├─→ [Login]
  │    │    │
  │    │    ├─→ Enter Email & Password
  │    │    │
  │    │    ├─→ Complete reCAPTCHA
  │    │    │
  │    │    ├─→ Click "Login" button
  │    │    │
  │    │    ├─→ AJAX POST to MainController?action=login
  │    │    │
  │    │    ├─→ Backend validates credentials
  │    │    │    │
  │    │    │    ├─→ [SUCCESS]
  │    │    │    │    ├─→ Create session
  │    │    │    │    ├─→ Show success toast
  │    │    │    │    └─→ Redirect to index-2.jsp
  │    │    │    │
  │    │    │    └─→ [FAIL]
  │    │    │         ├─→ Show error toast
  │    │    │         └─→ Stay on login form
  │    │    │
  │    │
  │    └─→ [Register]
  │         │
  │         ├─→ Enter Full Name, Email, Phone
  │         │
  │         ├─→ Enter Password & Confirm Password
  │         │
  │         ├─→ Accept Terms of Use
  │         │
  │         ├─→ Complete reCAPTCHA
  │         │
  │         ├─→ Client-side validation
  │         │    ├─→ Name: Only letters and spaces
  │         │    ├─→ Email: Valid format
  │         │    ├─→ Phone: Vietnam format
  │         │    ├─→ Password: Strong (6+ chars, mixed case, numbers, symbols)
  │         │    └─→ Password Match
  │         │
  │         ├─→ AJAX POST to MainController?action=register
  │         │
  │         ├─→ Backend creates user account
  │         │    │
  │         │    ├─→ [SUCCESS]
  │         │    │    ├─→ Send verification email
  │         │    │    ├─→ Show success toast
  │         │    │    └─→ Switch to Login form
  │         │    │
  │         │    └─→ [FAIL]
  │         │         ├─→ Show error toast
  │         │         └─→ Stay on register form
  │         │
  │
END
```

### 2. Password Reset Flow

```
START (Forgot Password)
  │
  ├─→ User clicks "Forgot Password" link
  │
  ├─→ Switch to Forgot Password form
  │
  ├─→ STEP 1: Enter Email
  │    │
  │    ├─→ User enters email address
  │    │
  │    ├─→ Validate email format
  │    │    │
  │    │    ├─→ [INVALID]
  │    │    │    └─→ Show error toast "Invalid Email"
  │    │    │
  │    │    └─→ [VALID]
  │    │         │
  │    │         ├─→ Click "Send Reset Code"
  │    │         │
  │    │         ├─→ POST to MainController?action=forgotPassword
  │    │         │
  │    │         ├─→ Backend generates 6-digit OTP
  │    │         │
  │    │         ├─→ Send OTP to user's email
  │    │         │
  │    │         ├─→ Show OTP input section
  │    │         │
  │    │         ├─→ Disable email input
  │    │         │
  │    │         ├─→ Change button to "Verify & Reset"
  │    │         │
  │    │         └─→ Start 60-second resend timer
  │    │
  │
  ├─→ STEP 2: Enter OTP
  │    │
  │    ├─→ User enters 6-digit code
  │    │    │
  │    │    ├─→ Auto-focus next input on digit entry
  │    │    │
  │    │    ├─→ Support paste (6 digits at once)
  │    │    │
  │    │    └─→ Keyboard navigation (arrows, backspace)
  │    │
  │    ├─→ Click "Verify & Reset" or press Enter
  │    │
  │    ├─→ Validate OTP length (must be 6 digits)
  │    │    │
  │    │    ├─→ [INCOMPLETE]
  │    │    │    └─→ Show error toast "Incomplete OTP"
  │    │    │
  │    │    └─→ [COMPLETE]
  │    │         │
  │    │         ├─→ POST to verify OTP endpoint
  │    │         │
  │    │         ├─→ Backend verifies OTP code
  │    │         │    │
  │    │         │    ├─→ [INVALID/EXPIRED]
  │    │         │    │    └─→ Show error toast
  │    │         │    │
  │    │         │    └─→ [VALID]
  │    │         │         │
  │    │         │         ├─→ Show success toast
  │    │         │         │
  │    │         │         ├─→ Redirect to reset-password.jsp
  │    │         │         │
  │    │         │         └─→ User enters new password
  │    │         │              │
  │    │         │              ├─→ Validate password strength
  │    │         │              │
  │    │         │              ├─→ Confirm password match
  │    │         │              │
  │    │         │              ├─→ Submit new password
  │    │         │              │
  │    │         │              └─→ Redirect to login
  │    │         │
  │    │
  │    └─→ [RESEND CODE]
  │         │
  │         ├─→ Click "Resend Code" (after 60s)
  │         │
  │         ├─→ Generate new OTP
  │         │
  │         ├─→ Send to email
  │         │
  │         ├─→ Clear OTP inputs
  │         │
  │         └─→ Restart 60s timer
  │
END
```

### 3. Map Search & Booking Flow

```
START (Map Page)
  │
  ├─→ User lands on map.jsp
  │
  ├─→ Initialize Leaflet map
  │    │
  │    ├─→ Load OpenStreetMap tiles
  │    │
  │    ├─→ Get user's geolocation
  │    │    │
  │    │    ├─→ [ALLOWED]
  │    │    │    └─→ Center map on user location
  │    │    │
  │    │    └─→ [DENIED]
  │    │         └─→ Center map on default location
  │    │
  │    ├─→ Fetch all stations from backend
  │    │
  │    └─→ Add station markers to map
  │         ├─→ Green marker: Available
  │         ├─→ Yellow marker: Busy
  │         └─→ Red marker: Offline
  │
  ├─→ SEARCH & FILTER
  │    │
  │    ├─→ User enters search query
  │    │    │
  │    │    ├─→ Filter stations by name/address
  │    │    │
  │    │    ├─→ Update dropdown panel list
  │    │    │
  │    │    └─→ Update map markers
  │    │
  │    └─→ User selects filter tab
  │         ├─→ "All" → Show all stations
  │         ├─→ "Available" → Show only available
  │         ├─→ "Busy" → Show only busy
  │         └─→ "Offline" → Show only offline
  │
  ├─→ STATION SELECTION
  │    │
  │    ├─→ User clicks station card in dropdown
  │    │    │
  │    │    ├─→ Highlight station on map
  │    │    │
  │    │    ├─→ Zoom to station location
  │    │    │
  │    │    └─→ Open info panel on right
  │    │
  │    └─→ User clicks station marker on map
  │         │
  │         ├─→ Show popup with basic info
  │         │
  │         ├─→ "View Details" button
  │         │
  │         └─→ Open full info panel
  │
  ├─→ VIEW STATION DETAILS
  │    │
  │    ├─→ Info Panel displays:
  │    │    ├─→ Station name
  │    │    ├─→ Full address
  │    │    ├─→ Status (Available/Busy/Offline)
  │    │    ├─→ Available chargers (e.g., 3/5)
  │    │    ├─→ Charging speed (Fast/Slow)
  │    │    ├─→ Connector types (Type 2, CCS, CHAdeMO)
  │    │    ├─→ Pricing (per kWh or per hour)
  │    │    ├─→ Operating hours
  │    │    ├─→ Amenities (WiFi, Restroom, Cafe)
  │    │    ├─→ Reviews & ratings
  │    │    └─→ Photos
  │    │
  │    └─→ Action buttons:
  │         ├─→ "Get Directions"
  │         ├─→ "Book Now"
  │         └─→ "Add to Favorites"
  │
  ├─→ BOOKING PROCESS
  │    │
  │    ├─→ User clicks "Book Now"
  │    │
  │    ├─→ Check user authentication
  │    │    │
  │    │    ├─→ [NOT LOGGED IN]
  │    │    │    └─→ Redirect to login page
  │    │    │
  │    │    └─→ [LOGGED IN]
  │    │         │
  │    │         ├─→ Open booking modal
  │    │         │
  │    │         ├─→ Select date & time
  │    │         │
  │    │         ├─→ Select duration
  │    │         │
  │    │         ├─→ Select charger type
  │    │         │
  │    │         ├─→ Select vehicle
  │    │         │
  │    │         ├─→ Review pricing
  │    │         │
  │    │         ├─→ Confirm booking
  │    │         │
  │    │         ├─→ POST to BookingController
  │    │         │
  │    │         ├─→ Backend creates booking
  │    │         │    │
  │    │         │    ├─→ [SUCCESS]
  │    │         │    │    ├─→ Show success toast
  │    │         │    │    ├─→ Send confirmation email
  │    │         │    │    └─→ Redirect to session-history.jsp
  │    │         │    │
  │    │         │    └─→ [FAIL]
  │    │         │         └─→ Show error toast
  │    │         │
  │    │
  │
END
```

---

## 📦 COMPONENT BREAKDOWN

### Toast Notification Component

```
┌─────────────────────────────────────────────────────────┐
│                   TOAST COMPONENT                        │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  ┌────────────────────────────────────────────────┐    │
│  │  [TOAST CONTAINER]                             │    │
│  │  Position: fixed, top-right                    │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [SUCCESS TOAST]                     │     │    │
│  │  │  ┌─────┐ Registration Successful    [X]    │    │
│  │  │  │  ✓  │ Redirecting to login...           │    │
│  │  │  └─────┘                                    │    │
│  │  │  ━━━━━━━━━━━━━━━━━━━━ (progress bar)      │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [ERROR TOAST]                       │     │    │
│  │  │  ┌─────┐ Login Failed              [X]    │    │
│  │  │  │  ✗  │ Invalid credentials               │    │
│  │  │  └─────┘                                    │    │
│  │  │  ━━━━━━━━━━━━━━━━━━━━ (progress bar)      │    │
│  │  └──────────────────────────────────────┘     │    │
│  └────────────────────────────────────────────────┘    │
│                                                          │
├─────────────────────────────────────────────────────────┤
│  Properties:                                             │
│  - type: 'success' | 'error'                            │
│  - title: string                                         │
│  - message: string                                       │
│  - duration: number (default 5000ms)                     │
│  - closable: boolean (default true)                      │
├─────────────────────────────────────────────────────────┤
│  Methods:                                                │
│  - show(options)                                         │
│  - remove(toast)                                         │
│  - success(title, message, duration)                     │
│  - error(title, message, duration)                       │
│  - clearAll()                                            │
├─────────────────────────────────────────────────────────┤
│  Events:                                                 │
│  - Auto-remove after duration                            │
│  - Click [X] to close                                    │
│  - Slide-in animation                                    │
│  - Slide-out animation on remove                         │
└─────────────────────────────────────────────────────────┘
```

### Login Form Component

```
┌─────────────────────────────────────────────────────────┐
│                     LOGIN FORM                           │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  ┌────────────────────────────────────────────────┐    │
│  │              Login                             │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [👤] Email                          │     │    │
│  │  │  ──────────────────────────────      │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [🔒] Password                   [👁]│     │    │
│  │  │  ──────────────────────────────      │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │                    Forgot Password? ────→     │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [reCAPTCHA v2 Widget]               │     │    │
│  │  │  I'm not a robot ☐                   │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  🛡️ Please verify reCAPTCHA to continue      │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │          LOGIN (disabled)            │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │     or login with social platforms            │    │
│  │           [Google] [Facebook]                 │    │
│  │                                                │    │
│  │     Don't have an account? Sign Up ────→      │    │
│  └────────────────────────────────────────────────┘    │
│                                                          │
├─────────────────────────────────────────────────────────┤
│  States:                                                 │
│  - active: Visible and interactive                       │
│  - hide: Hidden (when switching forms)                   │
│  - loading: Showing spinner during submit                │
├─────────────────────────────────────────────────────────┤
│  Validation:                                             │
│  - Email: Required, valid format                         │
│  - Password: Required                                    │
│  - reCAPTCHA: Must be verified                          │
├─────────────────────────────────────────────────────────┤
│  Actions:                                                │
│  - Submit: POST to MainController?action=login           │
│  - Forgot Password: Switch to forgot password form       │
│  - Sign Up: Switch to register form                      │
│  - Password Toggle: Show/hide password                   │
└─────────────────────────────────────────────────────────┘
```

### Register Form Component

```
┌─────────────────────────────────────────────────────────┐
│                   REGISTER FORM                          │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  ┌────────────────────────────────────────────────┐    │
│  │              Sign Up                           │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [👤] Username                       │     │    │
│  │  │  ──────────────────────────────      │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [✉️] Email                          │     │    │
│  │  │  ──────────────────────────────      │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [📱] Phone                          │     │    │
│  │  │  ──────────────────────────────      │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [🔒] Password                   [👁]│     │    │
│  │  │  ──────────────────────────────      │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [🔒] Confirm Password           [👁]│     │    │
│  │  │  ──────────────────────────────      │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  ☐ I agree to the terms of use               │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │  [reCAPTCHA v2 Widget]               │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │  ┌──────────────────────────────────────┐     │    │
│  │  │       SIGN UP (disabled)             │     │    │
│  │  └──────────────────────────────────────┘     │    │
│  │                                                │    │
│  │     Already have an account? Login ────→      │    │
│  └────────────────────────────────────────────────┘    │
│                                                          │
├─────────────────────────────────────────────────────────┤
│  Validation Rules:                                       │
│  ✅ Username: Only letters and spaces                   │
│  ✅ Email: Valid email format                           │
│  ✅ Phone: Vietnam format (0987654321 or +84...)       │
│  ✅ Password: Min 6 chars, uppercase, lowercase,       │
│              number, special character                   │
│  ✅ Confirm: Must match password                        │
│  ✅ Terms: Must be checked                              │
│  ✅ reCAPTCHA: Must be verified                         │
└─────────────────────────────────────────────────────────┘
```

### OTP Input Component

```
┌─────────────────────────────────────────────────────────┐
│                    OTP INPUT                             │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  We've sent a 6-digit code to your email                │
│                                                          │
│  ┌───┐ ┌───┐ ┌───┐ ┌───┐ ┌───┐ ┌───┐                │
│  │ 1 │ │ 2 │ │ 3 │ │ 4 │ │ 5 │ │ 6 │                │
│  └───┘ └───┘ └───┘ └───┘ └───┘ └───┘                │
│                                                          │
│            Resend Code (60s)                             │
│                                                          │
├─────────────────────────────────────────────────────────┤
│  Features:                                               │
│  ✅ Auto-focus next input on digit entry                │
│  ✅ Backspace moves to previous input                   │
│  ✅ Arrow keys for navigation                           │
│  ✅ Paste support (6 digits at once)                    │
│  ✅ Only accept numeric input                           │
│  ✅ Visual feedback on valid/invalid                    │
│  ✅ 60-second countdown before resend                   │
├─────────────────────────────────────────────────────────┤
│  State Management:                                       │
│  - Initial: All empty, waiting for input                │
│  - Filling: User typing, auto-focus next                │
│  - Complete: All 6 filled, ready to verify              │
│  - Verifying: Checking with backend                     │
│  - Success: OTP correct, show success toast             │
│  - Error: OTP wrong, clear and retry                    │
└─────────────────────────────────────────────────────────┘
```

### Map View Layout

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  [☰] [🗺️] [👤] [🔔] [⚙️] [🚪]    [🔍 Search stations...]          [?][⊕][⊖] │
│  └─ Left Sidebar                   └─ Search Bar                  └─ Controls│
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                               │
│  ┌──────────────────┐                                    ┌─────────────────┐│
│  │ STATION LIST     │                                    │ STATION DETAILS ││
│  │ ┌──────────┐    │                                    │                 ││
│  │ │ All      │    │       ╔═══════════════════╗        │ 🔌 Station A   ││
│  │ │Available │    │       ║                   ║        │ 📍 123 Main St  ││
│  │ │ Busy     │    │       ║    📍 Marker A    ║        │ ⚡ Fast Charge  ││
│  │ │ Offline  │    │       ║                   ║        │ 💰 $2.50/kWh    ││
│  │ └──────────┘    │       ║                   ║        │                 ││
│  │                 │       ║   LEAFLET MAP     ║        │ Available: 3/5  ││
│  │ 🔌 Station A    │       ║                   ║        │                 ││
│  │ 📍 123 Main St  │       ║  📍 Marker B      ║        │ ⭐⭐⭐⭐⭐ 4.5    ││
│  │ ⚡ Available    │       ║                   ║        │ (120 reviews)   ││
│  │ ━━━━━━━━━━━━   │       ║                   ║        │                 ││
│  │                 │       ║     📍 Marker C   ║        │ [Get Directions]││
│  │ 🔌 Station B    │       ║                   ║        │ [Book Now]      ││
│  │ 📍 456 Oak Ave  │       ║                   ║        │ [Add Favorite]  ││
│  │ ⚡ Busy         │       ║    📍 You         ║        │                 ││
│  │ ━━━━━━━━━━━━   │       ╚═══════════════════╝        └─────────────────┘│
│  │                 │                                                        │
│  │ 🔌 Station C    │                                                        │
│  │ 📍 789 Elm St   │                                                        │
│  │ ⚡ Offline      │                                                        │
│  │ ━━━━━━━━━━━━   │                                                        │
│  └──────────────────┘                                                        │
│  Dropdown Panel                                                              │
│  (Appears below search)                                                      │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 🔄 STATE MANAGEMENT

### Global State Variables (script.js)

```javascript
// Form State
let isRegister = false;           // Currently on register form?
let isForgotPassword = false;     // Currently on forgot password form?
let emailSubmitted = false;       // Email submitted for OTP?

// reCAPTCHA State
let loginCaptchaVerified = false;     // Login reCAPTCHA verified?
let registerCaptchaVerified = false;  // Register reCAPTCHA verified?

// OTP State
let resendTimer = null;           // Interval for resend countdown
let resendSeconds = 60;           // Countdown seconds

// Toast State
const toasts = [];                // Array of active toasts
```

### State Transitions

```
┌─────────────────────────────────────────────────────────┐
│                  FORM STATE MACHINE                      │
├─────────────────────────────────────────────────────────┤
│                                                          │
│              ┌─────────────┐                            │
│         ┌───│   LOGIN     │◄──────────┐                │
│         │    └─────────────┘           │                │
│         │         │  ▲                 │                │
│         │         │  │                 │                │
│    Register  Forgot│  │Back            │                │
│         │    Password│  │               │                │
│         │         │  │                 │                │
│         ▼         ▼  │                Back              │
│    ┌─────────┐  ┌──────────┐          │                │
│    │REGISTER │  │  FORGOT  │──────────┘                │
│    │         │  │ PASSWORD │                            │
│    └─────────┘  └──────────┘                            │
│         │             │                                  │
│         │             │                                  │
│      Success      OTP Sent                              │
│         │             │                                  │
│         ▼             ▼                                  │
│    ┌─────────┐  ┌──────────┐                            │
│    │  EMAIL  │  │   OTP    │                            │
│    │VERIFY   │  │  VERIFY  │                            │
│    └─────────┘  └──────────┘                            │
│         │             │                                  │
│      Verify        Verify                               │
│         │             │                                  │
│         └─────┬───────┘                                 │
│               │                                          │
│               ▼                                          │
│         ┌─────────────┐                                 │
│         │   LOGGED    │                                 │
│         │     IN      │                                 │
│         └─────────────┘                                 │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

---

## 📡 API ENDPOINTS

### Authentication Endpoints

```
POST /MainController?action=login
Request:
  - email: string
  - password: string
  - g-recaptcha-response: string

Response:
  {
    "success": boolean,
    "message": string,
    "user": {
      "id": number,
      "fullName": string,
      "email": string,
      "avatar": string,
      "role": string
    }
  }

─────────────────────────────────────────────────

POST /MainController?action=register
Request:
  - fullName: string
  - email: string
  - phone: string
  - password: string
  - confirmPassword: string
  - g-recaptcha-response: string

Response:
  {
    "success": boolean,
    "message": string
  }

─────────────────────────────────────────────────

POST /MainController?action=forgotPassword
Request:
  - email: string

Response:
  {
    "success": boolean,
    "message": string,
    "otp": string (mock only)
  }

─────────────────────────────────────────────────

POST /MainController?action=verifyOTP
Request:
  - email: string
  - otp: string

Response:
  {
    "success": boolean,
    "message": string,
    "resetToken": string
  }

─────────────────────────────────────────────────

POST /MainController?action=resetPassword
Request:
  - resetToken: string
  - newPassword: string
  - confirmPassword: string

Response:
  {
    "success": boolean,
    "message": string
  }
```

### Station Endpoints

```
GET /StationController?action=getAll
Response:
  {
    "success": boolean,
    "stations": [
      {
        "id": number,
        "name": string,
        "address": string,
        "latitude": number,
        "longitude": number,
        "status": "available" | "busy" | "offline",
        "totalChargers": number,
        "availableChargers": number,
        "chargingSpeed": "fast" | "slow",
        "pricing": number,
        "rating": number,
        "reviews": number
      }
    ]
  }

─────────────────────────────────────────────────

GET /StationController?action=getDetails&id={stationId}
Response:
  {
    "success": boolean,
    "station": {
      "id": number,
      "name": string,
      "description": string,
      "address": string,
      "latitude": number,
      "longitude": number,
      "status": string,
      "chargers": [
        {
          "type": "Type 2" | "CCS" | "CHAdeMO",
          "power": number,
          "available": boolean
        }
      ],
      "amenities": string[],
      "photos": string[],
      "reviews": [
        {
          "user": string,
          "rating": number,
          "comment": string,
          "date": string
        }
      ]
    }
  }
```

---

## 🎨 CSS ARCHITECTURE

### CSS Organization

```
styles.css (1327 lines)
├── 1. Global Styles (1-50)
│   ├── Font imports
│   ├── Reset styles
│   ├── Body background
│   └── Container layout
│
├── 2. Toast Notifications (37-165)
│   ├── Container positioning
│   ├── Toast card styles
│   ├── Success/Error variants
│   ├── Icon styles
│   └── Animations (slide in/out)
│
├── 3. Container & Wrapper (167-200)
│   ├── Main container
│   ├── Wrapper layout (flexbox)
│   └── Background blur effect
│
├── 4. Form Components (201-600)
│   ├── Form box positioning
│   ├── Input box with floating label
│   ├── Button styles
│   ├── Switch form links
│   └── Password toggle icon
│
├── 5. Image Container (601-650)
│   ├── Image positioning
│   ├── Welcome title overlays
│   └── Description overlays
│
├── 6. OTP Component (700-800)
│   ├── OTP section layout
│   ├── OTP inputs styling
│   ├── Resend button
│   └── Timer display
│
├── 7. reCAPTCHA (900-950)
│   ├── Container centering
│   ├── Notice text
│   └── Verified state
│
├── 8. Utility Classes (951-1000)
│   ├── .show / .hide
│   ├── .active
│   ├── .focused
│   └── .disabled
│
└── 9. Responsive (1100-1327)
    ├── Desktop (> 1024px)
    ├── Tablet (768px - 1024px)
    ├── Mobile (< 768px)
    └── Small mobile (< 480px)
```

### CSS Variables Usage

```css
:root {
    /* Colors */
    --primary-color: #10b981;
    --primary-dark: #059669;
    --error-color: #ef4444;
    --text-primary: #333;
    --text-secondary: #666;
    --border-color: rgba(0, 0, 0, 0.2);
    
    /* Spacing */
    --spacing-sm: 10px;
    --spacing-md: 20px;
    --spacing-lg: 30px;
    
    /* Border Radius */
    --radius-sm: 8px;
    --radius-md: 12px;
    --radius-lg: 30px;
    
    /* Shadows */
    --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.1);
    --shadow-md: 0 4px 15px rgba(0, 0, 0, 0.15);
    --shadow-lg: 0 20px 60px rgba(0, 0, 0, 0.25);
    
    /* Transitions */
    --transition-fast: 0.2s ease;
    --transition-normal: 0.3s ease;
    --transition-slow: 0.4s ease;
}
```

---

## 🔧 JAVASCRIPT PATTERNS

### 1. Class-Based Component (ToastManager)

```javascript
class ToastManager {
    constructor() {
        this.container = document.getElementById('toastContainer');
        this.toasts = [];
    }
    
    // Public methods
    show(options) { /* ... */ }
    remove(toast) { /* ... */ }
    success(title, message, duration) { /* ... */ }
    error(title, message, duration) { /* ... */ }
    clearAll() { /* ... */ }
}

// Singleton instance
const toast = new ToastManager();
```

### 2. Event Delegation Pattern

```javascript
// Instead of attaching listeners to each input
document.querySelectorAll('.input-box input').forEach(input => {
    input.addEventListener('focus', handleFocus);
    input.addEventListener('blur', handleBlur);
});

// Could use delegation
document.querySelector('.forms-container').addEventListener('focusin', (e) => {
    if (e.target.matches('.input-box input')) {
        handleFocus(e);
    }
});
```

### 3. State Machine Pattern

```javascript
const formStates = {
    LOGIN: 'login',
    REGISTER: 'register',
    FORGOT_PASSWORD: 'forgot_password'
};

let currentState = formStates.LOGIN;

function switchToState(newState) {
    // Hide all forms
    hideAllForms();
    
    // Update state
    currentState = newState;
    
    // Show appropriate form
    switch (newState) {
        case formStates.LOGIN:
            showLoginForm();
            break;
        case formStates.REGISTER:
            showRegisterForm();
            break;
        case formStates.FORGOT_PASSWORD:
            showForgotPasswordForm();
            break;
    }
}
```

### 4. Promise-Based AJAX

```javascript
async function submitForm(formData) {
    try {
        const response = await fetch(url, {
            method: 'POST',
            body: formData
        });
        
        if (!response.ok) {
            throw new Error('Network response was not ok');
        }
        
        const data = await response.json();
        return data;
    } catch (error) {
        console.error('Error:', error);
        throw error;
    }
}
```

---

## 📱 RESPONSIVE BREAKPOINTS

```
┌─────────────────────────────────────────────────────────┐
│              RESPONSIVE BREAKPOINTS                      │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  Large Desktop (> 1400px)                               │
│  ├─ Full width container (1200px max)                   │
│  ├─ All features enabled                                │
│  └─ Optimal spacing                                     │
│                                                          │
│  Desktop (1024px - 1400px)                              │
│  ├─ Container: 1000px                                   │
│  ├─ Side-by-side layout                                 │
│  └─ Full functionality                                  │
│                                                          │
│  Tablet (768px - 1024px)                                │
│  ├─ Container: 700px                                    │
│  ├─ Smaller fonts                                       │
│  ├─ Compact spacing                                     │
│  └─ Sidebar hidden on map page                          │
│                                                          │
│  Mobile (480px - 768px)                                 │
│  ├─ Container: 450px                                    │
│  ├─ Single column layout                                │
│  ├─ Image hidden on auth pages                          │
│  ├─ Bottom navigation on map                            │
│  └─ Touch-optimized controls                            │
│                                                          │
│  Small Mobile (< 480px)                                 │
│  ├─ Full width (no max-width)                           │
│  ├─ Minimal padding                                     │
│  ├─ Stacked elements                                    │
│  ├─ Larger touch targets                                │
│  └─ Simplified UI                                       │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

---

## 🎭 ANIMATION TIMELINE

### Form Switch Animation

```
Timeline: 0ms → 400ms

0ms:    Old form opacity: 1, scale: 1
        New form opacity: 0, scale: 0.9

100ms:  Old form opacity: 0.5, scale: 0.95

200ms:  Old form opacity: 0, scale: 0.9
        (Old form hidden)

250ms:  New form starts appearing
        New form opacity: 0, scale: 0.9

350ms:  New form opacity: 0.7, scale: 0.95

400ms:  New form opacity: 1, scale: 1
        (Animation complete)
```

### Toast Slide-In Animation

```
Timeline: 0ms → 400ms

0ms:    Toast translateX: 400px, opacity: 0

100ms:  Toast translateX: 300px, opacity: 0.3

200ms:  Toast translateX: 150px, opacity: 0.7

300ms:  Toast translateX: 50px, opacity: 0.9

400ms:  Toast translateX: 0, opacity: 1
        (Animation complete)

Progress bar: 5000ms animation
0ms:    Width: 100%
5000ms: Width: 0%
```

### OTP Input Focus Animation

```
When user types:
1. Input value changes
2. Border color: gray → green
3. Background: white → light green
4. Auto-focus next input (10ms delay)

When backspace:
1. Current input clears
2. Focus previous input (10ms delay)
3. Border color: green → gray
```

---

## 🔐 SECURITY CONSIDERATIONS

### 1. Input Validation

```javascript
// ✅ Client-side validation (UX)
- Email format check
- Phone format check
- Password strength check
- XSS prevention (sanitize inputs)

// ✅ Server-side validation (Security)
- Re-validate all inputs
- SQL injection prevention
- CSRF token verification
- Rate limiting
```

### 2. Authentication

```javascript
// ✅ reCAPTCHA v2
- Prevents bot attacks
- Required for login/register
- Expires after time

// ✅ Password Requirements
- Minimum 6 characters
- Uppercase letter
- Lowercase letter
- Number
- Special character

// ✅ Session Management
- HTTP-only cookies
- Secure flag (HTTPS)
- Session timeout
- CSRF protection
```

### 3. Data Protection

```javascript
// ✅ HTTPS only
- Encrypt data in transit
- Secure cookie flag
- HSTS header

// ✅ Password Hashing
- BCrypt algorithm (backend)
- Salt + hash
- Never store plain text

// ⚠️ Current Issues
- Passwords visible in console.log
- Client-side only validation
- Missing CSP headers
```

---

## 📊 PERFORMANCE METRICS

### Load Time Targets

```
┌─────────────────────────────────────────────────────────┐
│           PERFORMANCE TARGETS                            │
├─────────────────────────────────────────────────────────┤
│                                                          │
│  First Contentful Paint (FCP)                           │
│  Target: < 1.5s                                         │
│  ████████████████████░░░░  (Good)                       │
│                                                          │
│  Largest Contentful Paint (LCP)                         │
│  Target: < 2.5s                                         │
│  ██████████████████░░░░░░  (Good)                       │
│                                                          │
│  Time to Interactive (TTI)                              │
│  Target: < 3.8s                                         │
│  ████████████████░░░░░░░░  (Good)                       │
│                                                          │
│  Total Blocking Time (TBT)                              │
│  Target: < 200ms                                        │
│  ████████████████████████  (Excellent)                  │
│                                                          │
│  Cumulative Layout Shift (CLS)                          │
│  Target: < 0.1                                          │
│  ████████████████████████  (Excellent)                  │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

### Optimization Opportunities

```
1. ✅ Minimize CSS/JS files
2. ✅ Enable Gzip compression
3. ✅ Use CDN for static assets
4. ✅ Lazy load images
5. ✅ Defer non-critical JavaScript
6. ⚠️ Remove unused CSS (Bootstrap)
7. ⚠️ Code splitting for large JS files
8. ⚠️ Implement service workers
9. ⚠️ Add image optimization
10. ⚠️ Use WebP format for images
```

---

## 📚 BEST PRACTICES CHECKLIST

### ✅ Implemented

- [x] Responsive design
- [x] Form validation
- [x] Error handling with toast notifications
- [x] Loading states
- [x] Password strength requirements
- [x] reCAPTCHA integration
- [x] Keyboard navigation
- [x] Visual feedback on interactions
- [x] Mobile-friendly layout
- [x] Semantic HTML

### ⚠️ Needs Improvement

- [ ] Accessibility (ARIA labels)
- [ ] Unit tests
- [ ] Integration tests
- [ ] TypeScript for type safety
- [ ] State management library
- [ ] Error boundaries
- [ ] Analytics tracking
- [ ] Performance monitoring
- [ ] PWA capabilities
- [ ] Internationalization (i18n)

### ❌ Missing

- [ ] Automated testing
- [ ] CI/CD pipeline
- [ ] Code documentation (JSDoc)
- [ ] Component storybook
- [ ] E2E tests
- [ ] Security headers
- [ ] Content Security Policy
- [ ] Rate limiting UI
- [ ] Offline support
- [ ] Dark mode

---

**Document Version:** 1.0  
**Last Updated:** 2024-11-21  
**Author:** AI Code Review Assistant
