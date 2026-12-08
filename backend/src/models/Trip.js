const mongoose = require('mongoose');
const tripSchema = new mongoose.Schema({
  origin: { label: String, coordinates: [Number] },
  destination: { label: String, coordinates: [Number] },
  departureAt: Date,
  vehicleType: { type: String, default: 'shared' },
  seatsAvailable: { type: Number, default: 4 },
  fare: { type: Number, default: 0 },
  status: { type: String, enum: ['forming', 'confirmed', 'in_progress', 'completed', 'cancelled'], default: 'forming' },
  driver: { type: mongoose.Schema.Types.ObjectId, ref: 'User' }
}, { timestamps: true });
module.exports = mongoose.model('Trip', tripSchema);
