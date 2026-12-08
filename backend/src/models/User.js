const mongoose = require('mongoose');
const userSchema = new mongoose.Schema({
  phone: { type: String, required: true, unique: true, index: true },
  name: { type: String, default: '' },
  passwordHash: { type: String },
  role: { type: String, enum: ['passenger', 'driver', 'admin'], default: 'passenger' },
  defaultPaymentMethod: { type: String, enum: ['Cash', 'Mobile Money', 'Card'], default: 'Cash' },
  savedPlaces: { home: String, work: String },
  photoUrl: String,
  isVerified: { type: Boolean, default: false }
}, { timestamps: true });
module.exports = mongoose.model('User', userSchema);
