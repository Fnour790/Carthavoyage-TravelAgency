// src/components/client/MyReservations.tsx
import React, { useState, useEffect } from 'react';
import { Calendar, DollarSign, Users, XCircle, Eye, Loader2 } from 'lucide-react';
import { reservationApi } from '../../services/api';
import type { Reservation } from '../../types';
import { Button } from '../ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '../ui/card';
import { Badge } from '../ui/badge';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from '../ui/dialog';
import { format } from 'date-fns';

const MyReservations: React.FC = () => {
  const [reservations, setReservations] = useState<Reservation[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    fetchReservations();
  }, []);

  const parsePassengerDetails = (details: any): any[] => {
    if (!details) return [];

    // If it's already an array, return it
    if (Array.isArray(details)) return details;

    // If it's a string, try to parse it as JSON
    if (typeof details === 'string') {
      try {
        const parsed = JSON.parse(details);
        return Array.isArray(parsed) ? parsed : [];
      } catch (e) {
        console.error('Error parsing passenger details:', e);
        return [];
      }
    }

    // If it's an object but not array, try to convert
    if (typeof details === 'object') {
      // Check if it has passenger structure
      if (details.full_name || details.passport_number) {
        return [details];
      }
      return Object.values(details).filter(item => item && typeof item === 'object');
    }

    return [];
  };

  const fetchReservations = async () => {
    try {
      setLoading(true);
      setError(null);
      const response = await reservationApi.getAll();

      // Handle different response formats
      let reservationsData: any[] = [];
      if (Array.isArray(response.data)) {
        reservationsData = response.data;
      } else if (response.data && typeof response.data === 'object' && 'data' in response.data && Array.isArray((response.data as any).data)) {
        reservationsData = (response.data as any).data;
      } else {
        reservationsData = [];
      }

      // Parse passenger_details for each reservation
      const parsedReservations = reservationsData.map((reservation: any) => ({
        ...reservation,
        passenger_details: parsePassengerDetails(reservation.passenger_details),
        special_requests: reservation.special_requests || null,
      }));

      setReservations(parsedReservations);
    } catch (error) {
      console.error('Error fetching reservations:', error);
      setError('Failed to load your reservations');
      setReservations([]);
    } finally {
      setLoading(false);
    }
  };

  const handleCancel = async (id: number) => {
    if (confirm('Are you sure you want to cancel this reservation?')) {
      try {
        await reservationApi.cancel(id);
        await fetchReservations();
        alert('Reservation cancelled successfully');
      } catch (error: any) {
        console.error('Error cancelling reservation:', error);
        alert(error.response?.data?.message || 'Failed to cancel reservation. Please try again.');
      }
    }
  };

  const getStatusColor = (status: string) => {
    const colors: Record<string, string> = {
      pending: 'bg-yellow-500',
      confirmed: 'bg-green-500',
      cancelled: 'bg-red-500',
      rejected: 'bg-gray-500',
    };
    return colors[status] || 'bg-gray-500';
  };

  const getStatusText = (status: string) => {
    const texts: Record<string, string> = {
      pending: 'Pending Approval',
      confirmed: 'Confirmed',
      cancelled: 'Cancelled',
      rejected: 'Rejected',
    };
    return texts[status] || status;
  };

  if (loading) {
    return (
      <div className="flex justify-center items-center h-64">
        <Loader2 className="h-8 w-8 animate-spin text-blue-600" />
      </div>
    );
  }

  if (error) {
    return (
      <div className="text-center py-12">
        <div className="bg-red-50 border border-red-200 rounded-lg p-4 mb-4">
          <p className="text-red-600">{error}</p>
        </div>
        <Button onClick={fetchReservations} variant="outline">
          Try Again
        </Button>
      </div>
    );
  }

  if (reservations.length === 0) {
    return (
      <div className="text-center py-12">
        <Calendar className="h-16 w-16 text-gray-400 mx-auto mb-4" />
        <h3 className="text-lg font-medium text-gray-900 mb-2">No reservations yet</h3>
        <p className="text-gray-500 mb-4">Start your journey by booking a voyage!</p>
        <Button onClick={() => window.location.href = '/dashboard/client/voyages'}>
          Explore Voyages
        </Button>
      </div>
    );
  }

  return (
    <div>
      <h1 className="text-2xl font-bold mb-6">My Reservations</h1>
      <p className="text-gray-500 mb-4">You have {reservations.length} reservation(s)</p>

      <div className="grid gap-4">
        {reservations.map((reservation) => (
          <Card key={reservation.id}>
            <CardHeader>
              <div className="flex justify-between items-start flex-wrap gap-2">
                <div>
                  <CardTitle className="text-xl">
                    {reservation.voyage?.title || 'Unknown Voyage'}
                  </CardTitle>
                  <p className="text-sm text-gray-500">
                    Reservation #{reservation.reservation_number}
                  </p>
                </div>
                <Badge className={getStatusColor(reservation.status)}>
                  {getStatusText(reservation.status)}
                </Badge>
              </div>
            </CardHeader>
            <CardContent>
              <div className="grid md:grid-cols-3 gap-4 mb-4">
                <div className="flex items-center gap-2">
                  <Calendar className="h-4 w-4 text-blue-600" />
                  <div>
                    <p className="text-sm text-gray-500">Travel Dates</p>
                    <p className="font-medium text-sm">
                      {reservation.voyage?.start_date && format(new Date(reservation.voyage.start_date), 'PPP')} -{' '}
                      {reservation.voyage?.end_date && format(new Date(reservation.voyage.end_date), 'PPP')}
                    </p>
                  </div>
                </div>
                <div className="flex items-center gap-2">
                  <Users className="h-4 w-4 text-blue-600" />
                  <div>
                    <p className="text-sm text-gray-500">Travelers</p>
                    <p className="font-medium">{reservation.number_of_people} people</p>
                  </div>
                </div>
                <div className="flex items-center gap-2">
                  <DollarSign className="h-4 w-4 text-green-600" />
                  <div>
                    <p className="text-sm text-gray-500">Total Price</p>
                    <p className="font-bold text-green-600">${reservation.total_price}</p>
                  </div>
                </div>
              </div>

              <div className="flex gap-2">
                <Dialog>
                  <DialogTrigger >
                    <Eye className="h-4 w-4 mr-1" />
                    View Details
                  </DialogTrigger>
                  <DialogContent className="max-w-2xl max-h-[80vh] overflow-y-auto">
                    <DialogHeader>
                      <DialogTitle>Reservation Details</DialogTitle>
                    </DialogHeader>
                    <div className="space-y-4">
                      <div>
                        <h3 className="font-semibold text-sm mb-1">Reservation Number</h3>
                        <p className="text-gray-700">{reservation.reservation_number}</p>
                      </div>

                      <div>
                        <h3 className="font-semibold text-sm mb-1">Reservation Date</h3>
                        <p className="text-gray-700">
                          {reservation.reservation_date && format(new Date(reservation.reservation_date), 'PPP')}
                        </p>
                      </div>

                      <div>
                        <h3 className="font-semibold text-sm mb-1">Voyage Details</h3>
                        <p className="text-gray-700 font-medium">{reservation.voyage?.title}</p>
                        <p className="text-sm text-gray-500">
                          {reservation.voyage?.destination?.city}, {reservation.voyage?.destination?.country}
                        </p>
                        <p className="text-sm text-gray-500">
                          {reservation.voyage?.start_date && format(new Date(reservation.voyage.start_date), 'PPP')} -{' '}
                          {reservation.voyage?.end_date && format(new Date(reservation.voyage.end_date), 'PPP')}
                        </p>
                      </div>

                      {reservation.special_requests && (
                        <div>
                          <h3 className="font-semibold text-sm mb-1">Special Requests</h3>
                          <p className="text-gray-700">{reservation.special_requests}</p>
                        </div>
                      )}

                      {reservation.passenger_details && reservation.passenger_details.length > 0 && (
                        <div>
                          <h3 className="font-semibold text-sm mb-2">Passenger Details</h3>
                          <div className="space-y-3">
                            {reservation.passenger_details.map((passenger, idx) => (
                              <div key={idx} className="p-3 bg-gray-50 rounded-lg">
                                <p className="font-medium text-sm">{passenger.full_name || 'Unnamed'}</p>
                                <div className="grid grid-cols-2 gap-2 mt-1 text-sm">
                                  <p className="text-gray-600">
                                    <span className="text-xs text-gray-400">Passport:</span> {passenger.passport_number || 'N/A'}
                                  </p>
                                  <p className="text-gray-600">
                                    <span className="text-xs text-gray-400">DOB:</span>{' '}
                                    {passenger.date_of_birth ? format(new Date(passenger.date_of_birth), 'PPP') : 'N/A'}
                                  </p>
                                  {passenger.special_needs && (
                                    <p className="col-span-2 text-sm text-gray-600">
                                      <span className="text-xs text-gray-400">Special Needs:</span> {passenger.special_needs}
                                    </p>
                                  )}
                                </div>
                              </div>
                            ))}
                          </div>
                        </div>
                      )}

                      {reservation.cancellation_reason && (
                        <div>
                          <h3 className="font-semibold text-sm mb-1">Cancellation Reason</h3>
                          <p className="text-red-600">{reservation.cancellation_reason}</p>
                          {reservation.cancelled_at && (
                            <p className="text-sm text-gray-500 mt-1">
                              Cancelled on: {format(new Date(reservation.cancelled_at), 'PPP')}
                            </p>
                          )}
                        </div>
                      )}

                      <div>
                        <h3 className="font-semibold text-sm mb-1">Payment Summary</h3>
                        <p className="text-gray-700">
                          Total Amount: <span className="font-bold text-green-600">${reservation.total_price}</span>
                        </p>
                        <p className="text-gray-700">Number of Travelers: {reservation.number_of_people}</p>
                        <p className="text-sm text-gray-500">
                          Price per person: ${reservation.voyage?.price || (reservation.total_price / reservation.number_of_people).toFixed(2)}
                        </p>
                      </div>
                    </div>
                  </DialogContent>
                </Dialog>

                {reservation.status === 'pending' && (
                  <Button
                    variant="destructive"
                    size="sm"
                    onClick={() => handleCancel(reservation.id)}
                  >
                    <XCircle className="h-4 w-4 mr-1" />
                    Cancel
                  </Button>
                )}
              </div>
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  );
};

export default MyReservations;