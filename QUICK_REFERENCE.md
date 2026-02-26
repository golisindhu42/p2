# Quick Reference Card 🚀

## Test Credentials
```
Email: test@infraguard.com
Password: TestPass123!
```

## URLs
- Frontend: http://localhost:5173
- Backend API: http://localhost:8000
- API Docs: http://localhost:8000/docs

## Login Flow
1. Go to http://localhost:5173
2. Enter: test@infraguard.com / TestPass123!
3. Check backend terminal for OTP (6 digits)
4. Enter OTP
5. Access dashboard

## Logout
- Click "Logout" button in sidebar (bottom left)

## Create New User
1. Go to http://localhost:5173/signup
2. Fill form with strong password
3. Check backend terminal for verification link
4. Click link to verify
5. Login with new credentials

## Verify User Manually
```bash
cd backend
python verify_user.py
```

## Check OTP in Terminal
Look for: `[MOCK EMAIL] OTP: 123456`

## Password Requirements
- ✓ At least 8 characters
- ✓ One uppercase letter
- ✓ One lowercase letter
- ✓ One number
- ✓ One special character

## Features
✅ 2-Step Login (Credentials + OTP)
✅ Signup with Password Strength Meter
✅ Protected Routes
✅ Logout Functionality
✅ Email Verification
✅ Rate Limiting
✅ Form Validation
✅ Toast Notifications

## Documentation
- `AUTH_TESTING_GUIDE.md` - Complete testing guide
- `UPDATES_SUMMARY.md` - What's new
- `AUTH_SYSTEM_IMPLEMENTATION.md` - Technical details
- `LOGIN_SIGNUP_GUIDE.md` - User guide

## Troubleshooting
- **Can't login?** Use test credentials above
- **No OTP?** Check backend terminal
- **Redirected to login?** This is normal for protected routes
- **Need to verify?** Run `python verify_user.py`

---
**System Status: ✅ Ready to Test**
