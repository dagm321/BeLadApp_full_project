const router = require('express').Router();
const auth = require('../middleware/auth');
const Trip = require('../models/Trip');
const Booking = require('../models/Booking');

router.get('/', async (req, res) => {
  const filter = { status: { $in: ['forming', 'confirmed'] } };
  if (req.query.destination) filter['destination.label'] = new RegExp(req.query.destination, 'i');
  const trips = await Trip.find(filter).sort({ departureAt: 1 }).limit(50);
  res.json({ trips });
});

router.post('/', auth, async (req, res) => {
  const trip = await Trip.create({ ...req.body, driver: req.user.id });
  res.status(201).json({ trip });
});

router.post('/:id/book', auth, async (req, res) => {
  const trip = await Trip.findById(req.params.id);
  if (!trip || trip.status === 'cancelled') return res.status(404).json({ message: 'Trip unavailable' });
  const seats = Math.max(1, Number(req.body.seats || 1));
  if (trip.seatsAvailable < seats) return res.status(409).json({ message: 'Not enough seats available' });
  trip.seatsAvailable -= seats;
  await trip.save();
  const booking = await Booking.create({ passenger: req.user.id, trip: trip._id, seats, paymentMethod: req.body.paymentMethod || 'Cash' });
  res.status(201).json({ booking, trip });
});

module.exports = router;
