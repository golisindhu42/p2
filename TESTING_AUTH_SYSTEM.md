# 🧪 Testing the Authentication System

## ✅ Test User Created

A test user has been created for easy testing:

```
Email: test@infraguard.com
Password: TestPass123!
Status: ✅ Verified and Active
```

## 🎯 Complete Login Flow Test

### Step 1: Go to Login Page
```
http://localhost:5173/login
```

### Step 2: Enter Credentials
- **Email**: `test@infraguard.com`
- **Password**: `TestPass123!`
- Click **"Sign In"**

### Step 3: Get OTP from Backend Console
After clicking "Sign In", check the backend terminal (Terminal 9) for:
```
INFO:app.services.email_service:[MOCK EMAIL] OTP: 123456
```

The 6-digit code will be displayed in the logs.

### Step 4: Enter OTP
- Enter the 6-digit OTP from the console
- Click **"Verify & Continue"**

### Step 5: Success!
- You'll be redirected to the dashboard
- JWT tokens are stored in localStorage
- You're now logged in!

## 🆕 Testing Signup Flow

### Step 1: Go to Signup Page
```
http://localhost:5173/signup
```

### Step 2: Fill the Form
- **Full Name**: Your Name
- **Email**: your-email@example.com
- **Phone**: +1234567890 (optional)
- **Password**: Must meet all requirements:
  - ✓ At least 8 characters
  - ✓ One uppercase letter
  - ✓ One lowercase letter
  - ✓ One number
  - ✓ One special character
- **Confirm Password**: Same as password

Watch the password strength meter change as you type!

### Step 3: Submit
- Click **"Create Account"**
- Success message appears
- Check backend console for verification email

### Step 4: Verify Email (Manual for Testing)
Run this command to verify the new user:
```bash
cd backend
python verify_user.py your-email@example.com
```

### Step 5: Login
- Go to login page
- Use your new credentials
- Complete OTP verification

## 🔧 Utility Scripts

### Verify Any User
```bash
cd backend
python verify_user.py <email>
```

### Create Test User
```bash
cd backend
python create_test_user.py
```

## 📊 Check User Status

### Using API
```bash
# Health check
curl http://localhost:8000/health

# Try login (will show if user exists/verified)
curl -X POST http://localhost:8000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@infraguard.com","password":"TestPass123!"}'
```

## 🐛 Common Issues & Solutions

### "Invalid credentials"
**Cause**: Wrong email/password or user not verified

**Solution**:
1. Check email spelling
2. Verify password (case-sensitive)
3. Run: `python verify_user.py <email>`

### "Please verify your email first"
**Cause**: User not verified

**Solution**:
```bash
cd backend
python verify_user.py <email>
```

### "Account locked"
**Cause**: Too many failed login attempts (5+)

**Solution**: Wait 30 minutes or manually unlock in database

### OTP not showing
**Cause**: Backend console not visible

**Solution**: 
1. Check Terminal 9 (backend process)
2. Look for: `[MOCK EMAIL] OTP: 123456`
3. Use that 6-digit code

### "OTP expired or invalid"
**Cause**: OTP older than 5 minutes or already used

**Solution**:
1. Go back to login page
2. Login again to get new OTP
3. Use new OTP within 5 minutes

## 📝 Testing Checklist

### Signup Flow
- [ ] Navigate to /signup
- [ ] Fill all required fields
- [ ] Watch password strength meter
- [ ] See all password requirements checked
- [ ] Submit form
- [ ] See success message
- [ ] Verify user with script
- [ ] Login with new account

### Login Flow
- [ ] Navigate to /login
- [ ] Enter test credentials
- [ ] Click Sign In
- [ ] See OTP screen
- [ ] Check backend console for OTP
- [ ] Enter OTP
- [ ] Click Verify & Continue
- [ ] Redirected to dashboard
- [ ] Tokens stored in localStorage

### Security Features
- [ ] Password strength validation works
- [ ] Email format validation works
- [ ] Password visibility toggle works
- [ ] Error messages display correctly
- [ ] Loading states show during API calls
- [ ] Toast notifications appear
- [ ] OTP expires after 5 minutes
- [ ] Account locks after 5 failed attempts

### UI/UX
- [ ] Responsive on mobile
- [ ] Responsive on tablet
- [ ] Responsive on desktop
- [ ] Animations smooth
- [ ] Forms accessible
- [ ] Error states clear
- [ ] Success states clear

## 🎯 Quick Test Commands

### PowerShell (Windows)

**Test Signup:**
```powershell
$body = @{
    email = "newuser@test.com"
    password = "SecurePass123!"
    full_name = "New User"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8000/auth/signup" -Method Post -ContentType "application/json" -Body $body
```

**Test Login:**
```powershell
$body = @{
    email = "test@infraguard.com"
    password = "TestPass123!"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8000/auth/login" -Method Post -ContentType "application/json" -Body $body
```

**Test OTP Verification:**
```powershell
$body = @{
    email = "test@infraguard.com"
    otp = "123456"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8000/auth/verify-otp" -Method Post -ContentType "application/json" -Body $body
```

## 📸 What to Expect

### Login Page
- Clean gradient background
- Email and password fields
- Password visibility toggle
- "Forgot password?" link
- "Sign up" link
- Loading spinner during submission

### OTP Screen
- Email confirmation message
- 6-digit OTP input
- "Resend OTP" button
- "Back to login" button
- Loading spinner during verification

### Signup Page
- Full registration form
- Real-time password strength meter
- Visual password requirements checklist
- Confirm password field
- Loading spinner during submission
- Link to login page

## 🎉 Success Indicators

### Successful Signup:
- ✅ Green success toast
- ✅ "Please check your email" message
- ✅ Redirect to login page after 2 seconds

### Successful Login:
- ✅ "OTP sent" message
- ✅ OTP screen appears
- ✅ OTP visible in backend console

### Successful OTP Verification:
- ✅ "Login successful!" toast
- ✅ Redirect to dashboard
- ✅ Tokens in localStorage
- ✅ User can access protected routes

## 🔐 Security Notes

- Passwords are hashed with bcrypt (12 rounds)
- OTPs are hashed with SHA-256
- OTPs expire in 5 minutes
- Account locks after 5 failed attempts
- JWT tokens: 15min access, 30day refresh
- All validation on both client and server
- CORS configured for localhost
- SQL injection prevented (ORM)
- XSS protection ready

## 📚 Additional Resources

- **API Documentation**: http://localhost:8000/docs
- **Backend Health**: http://localhost:8000/health
- **Frontend**: http://localhost:5173
- **Login**: http://localhost:5173/login
- **Signup**: http://localhost:5173/signup

---

**Ready to test? Start with the test user credentials above!** 🚀
