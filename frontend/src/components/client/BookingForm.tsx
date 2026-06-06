// src/components/client/BookingForm.tsx
import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { ArrowLeft, User, Calendar, FileText } from 'lucide-react';
import { reservationApi } from '../../services/api';
import type { Voyage } from '../../types';
import { Button } from '../ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '../ui/card';
import { Input } from '../ui/input';
import { Label } from '../ui/label';
import { Textarea } from '../ui/textarea';

interface BookingFormProps {
  voyage: Voyage;
  onBack: () => void;
}

const BookingForm: React.FC<BookingFormProps> = ({ voyage, onBack }) => {
  const [numberOfPeople, setNumberOfPeople] = useState(1);
  const [specialRequests, setSpecialRequests] = useState('');
  const [passengerDetails, setPassengerDetails] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const navigate = useNavigate();

  const handlePeopleChange = (value: number) => {
    setNumberOfPeople(value);
    generatePassengerForms(value);
  };

  const generatePassengerForms = (count: number) => {
    const forms = [];
    for (let i = 0; i < count; i++) {
      forms.push({
        full_name: '',
        passport_number: '',
        date_of_birth: '',
        special_needs: '',
      });
    }
    setPassengerDetails(forms);
  };

  const handlePassengerChange = (index: number, field: string, value: string) => {
    const updated = [...passengerDetails];
    updated[index][field] = value;
    setPassengerDetails(updated);
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLoading(true);

    try {
      await reservationApi.create({
        voyage_id: voyage.id,
        number_of_people: numberOfPeople,
        special_requests: specialRequests,
        passenger_details: passengerDetails,
      });
      navigate('/dashboard/client/reservations');
    } catch (error) {
      console.error('Error creating reservation:', error);
      alert('Failed to create reservation. Please try again.');
    } finally {
      setLoading(false);
    }
  };

  const totalPrice = voyage.price * numberOfPeople;

  return (
    <div className="max-w-3xl mx-auto">
      <Button variant="ghost" onClick={onBack} className="mb-4">
        <ArrowLeft className="h-4 w-4 mr-2" />
        Back to Voyage
      </Button>

      <form onSubmit={handleSubmit}>
        <Card>
          <CardHeader>
            <CardTitle>Complete Your Booking</CardTitle>
          </CardHeader>
          <CardContent className="space-y-6">
            {/* Voyage Summary */}
            <div className="bg-blue-50 p-4 rounded-lg">
              <h3 className="font-semibold mb-2">{voyage.title}</h3>
              <p className="text-sm text-gray-600">
                {voyage.destination?.city}, {voyage.destination?.country}
              </p>
              <p className="text-sm text-gray-600">
                {new Date(voyage.start_date).toLocaleDateString()} -{' '}
                {new Date(voyage.end_date).toLocaleDateString()}
              </p>
            </div>

            {/* Number of Travelers */}
            <div className="space-y-2">
              <Label>Number of Travelers</Label>
              <Input
                type="number"
                min="1"
                max={voyage.available_spots}
                value={numberOfPeople}
                onChange={(e) => handlePeopleChange(parseInt(e.target.value))}
                required
              />
              <p className="text-xs text-gray-500">
                Maximum {voyage.available_spots} spots available
              </p>
            </div>

            {/* Passenger Details */}
            {passengerDetails.map((passenger, idx) => (
              <div key={idx} className="border rounded-lg p-4 space-y-3">
                <h4 className="font-medium flex items-center gap-2">
                  <User className="h-4 w-4" />
                  Traveler {idx + 1}
                </h4>
                <div className="grid grid-cols-2 gap-3">
                  <div className="space-y-1">
                    <Label className="text-sm">Full Name</Label>
                    <Input
                      placeholder="Full name as in passport"
                      value={passenger.full_name}
                      onChange={(e) => handlePassengerChange(idx, 'full_name', e.target.value)}
                      required
                    />
                  </div>
                  <div className="space-y-1">
                    <Label className="text-sm">Passport Number</Label>
                    <Input
                      placeholder="Passport number"
                      value={passenger.passport_number}
                      onChange={(e) => handlePassengerChange(idx, 'passport_number', e.target.value)}
                      required
                    />
                  </div>
                  <div className="space-y-1">
                    <Label className="text-sm">Date of Birth</Label>
                    <Input
                      type="date"
                      value={passenger.date_of_birth}
                      onChange={(e) => handlePassengerChange(idx, 'date_of_birth', e.target.value)}
                      required
                    />
                  </div>
                  <div className="space-y-1">
                    <Label className="text-sm">Special Needs (Optional)</Label>
                    <Input
                      placeholder="Dietary, medical, etc."
                      value={passenger.special_needs}
                      onChange={(e) => handlePassengerChange(idx, 'special_needs', e.target.value)}
                    />
                  </div>
                </div>
              </div>
            ))}

            {/* Special Requests */}
            <div className="space-y-2">
              <Label>Special Requests</Label>
              <Textarea
                placeholder="Any special requests or requirements?"
                value={specialRequests}
                onChange={(e) => setSpecialRequests(e.target.value)}
                rows={3}
              />
            </div>

            {/* Price Summary */}
            <div className="bg-gray-50 p-4 rounded-lg">
              <div className="flex justify-between mb-2">
                <span>Price per person</span>
                <span>${voyage.price}</span>
              </div>
              <div className="flex justify-between mb-2">
                <span>Number of travelers</span>
                <span>x {numberOfPeople}</span>
              </div>
              <div className="flex justify-between pt-2 border-t font-bold">
                <span>Total Price</span>
                <span className="text-xl text-green-600">${totalPrice}</span>
              </div>
            </div>

            {/* Submit Button */}
            <Button type="submit" className="w-full" size="lg" disabled={loading}>
              {loading ? 'Processing...' : `Confirm Booking - $${totalPrice}`}
            </Button>
          </CardContent>
        </Card>
      </form>
    </div>
  );
};

export default BookingForm;