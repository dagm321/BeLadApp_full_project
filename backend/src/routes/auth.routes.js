const router = require('express').Router();
const jwt = require('jsonwebtoken');
const User = require('../models/User');

const otpStore = new Map(); // Replace with expiring Redis storage for production.

router.post('/request-otp', async (req, res) => {
  const phone = String(req.body.phone || '').trim();
  if (!phone) return res.status(400).json({ message: 'Phone number is required' });
  const code = process.env.NODE_ENV === 'development' ? '123456' : String(Math.floor(100000 + Math.random() * 900000));
  otpStore.set(phone, { code, expiresAt: Date.now() + 5 * 60 * 1000 });
  // Production: send code through an SMS gateway; never return it in the API response.
  res.json({ message: 'OTP generated', ...(process.env.NODE_ENV === 'development' ? { developmentCode: code } : {}) });
});

router.post('/verify-otp', async (req, res) => {
  const phone = String(req.body.phone || '').trim();
  const code = String(req.body.code || '').trim();
  const saved = otpStore.get(phone);
  if (!saved || saved.code !== code || saved.expiresAt < Date.now())
    return res.status(400).json({ message: 'Invalid or expired verification code' });
  otpStore.delete(phone);
  const user = await User.findOneAndUpdate({ phone }, { isVerified: true }, { new: true, upsert: true, setDefaultsOnInsert: true });
  const token = jwt.sign({ id: user._id, role: user.role }, process.env.JWT_SECRET, { expiresIn: '14d' });
  res.json({ token, user: { id: user._id, phone: user.phone, name: user.name, role: user.role } });
});

module.exports = router;
