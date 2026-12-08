const mongoose = require('mongoose');
const bookingSchema = new mongoose.Schema({
  passenger: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  trip: { type: mongoose.Schema.Types.ObjectId, ref: 'Trip', required: true },
  seats: { type: Number, default: 1 },
  paymentMethod: { type: String, enum: ['Cash', 'Mobile Money', 'Card'], default: 'Cash' },
  status: { type: String, enum: ['pending', 'confirmed', 'cancelled', 'completed'], default: 'pending' }
}, { timestamps: true });
module.exports = mongoose.model('Booking', bookingSchema);
