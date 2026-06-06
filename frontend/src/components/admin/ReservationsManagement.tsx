// src/components/admin/ReservationsManagement.tsx
import React, { useState, useEffect } from 'react';
import { Check, X, Eye, Loader2 } from 'lucide-react';
import { reservationApi } from '../../services/api';
import type { Reservation } from '../../types';
import { Button } from '../ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '../ui/card';
import { Badge } from '../ui/badge';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from '../ui/dialog';
import { format } from 'date-fns';

const ReservationsManagement: React.FC = () => {
  const [reservations, setReservations] = useState<Reservation[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    fetchReservations();
  }, []);

  const fetchReservations = async () => {
    try {
      setLoading(true);
      setError(null);
      const response = await reservationApi.getAll();
      const responseData = (response as any).data;
      
      // Handle different response formats
      let reservationsData = [];
      if (Array.isArray(responseData)) {
        reservationsData = responseData;
      } else if (responseData?.data && Array.isArray(responseData.data)) {
        reservationsData = responseData.data;
      } else if (responseData?.reservations && Array.isArray(responseData.reservations)) {
        reservationsData = responseData.reservations;
      } else {
        reservationsData = [];
      }
      
      // Parse passenger_details if they're strings
      const parsedReservations = reservationsData.map((reservation: any) => ({
        ...reservation,
        passenger_details: parsePassengerDetails(reservation.passenger_details),
        special_requests: reservation.special_requests || null,
      }));
      
      setReservations(parsedReservations);
    } catch (error) {
      console.error('Error fetching reservations:', error);
      setError('Failed to fetch reservations');
      setReservations([]);
    } finally {
      setLoading(false);
    }
  };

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
      return Object.values(details).filter(item => item && typeof item === 'object');
    }
    
    return [];
  };

  const handleStatusUpdate = async (id: number, status: string) => {
    try {
      await reservationApi.updateStatus(id, status);
      await fetchReservations();
    } catch (error) {
      console.error('Error updating reservation:', error);
      alert('Failed to update reservation status');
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
      pending: 'Pending',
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
      <div className="bg-red-50 border border-red-200 rounded-lg p-4 text-red-700">
        <p>{error}</p>
        <Button onClick={fetchReservations} className="mt-2" variant="outline">
          Try Again
        </Button>
      </div>
    );
  }

  if (reservations.length === 0) {
    return (
      <div>
        <h1 className="text-2xl font-bold mb-6">Manage Reservations</h1>
        <div className="text-center py-12 bg-gray-50 rounded-lg">
          <p className="text-gray-500">No reservations found.</p>
        </div>
      </div>
    );
  }

  return (
    <div>
      <h1 className="text-2xl font-bold mb-6">Manage Reservations</h1>
      <p className="text-gray-500 mb-4">Total: {reservations.length} reservations</p>
      
      <div className="grid gap-4">
        {reservations.map((reservation) => (
          <Card key={reservation.id}>
            <CardHeader>
              <div className="flex justify-between items-start flex-wrap gap-2">
                <div>
                  <CardTitle className="text-lg">
                    Reservation #{reservation.reservation_number}
                  </CardTitle>
                  <p className="text-sm text-gray-500">
                    {reservation.voyage?.title || 'Unknown Voyage'} - 
                    {reservation.reservation_date && format(new Date(reservation.reservation_date), 'PPP')}
                  </p>
                </div>
                <Badge className={getStatusColor(reservation.status)}>
                  {getStatusText(reservation.status)}
                </Badge>
              </div>
            </CardHeader>
            <CardContent>
              <div className="grid md:grid-cols-2 gap-4 mb-4">
                <div>
                  <p className="text-sm text-gray-500">Client</p>
                  <p className="font-medium">{reservation.user?.name || 'Unknown'}</p>
                  <p className="text-sm">{reservation.user?.email || 'No email'}</p>
                </div>
                <div>
                  <p className="text-sm text-gray-500">Travel Details</p>
                  <p className="font-medium">{reservation.number_of_people || 1} traveler(s)</p>
                  <p className="font-semibold text-green-600">Total: ${reservation.total_price || 0}</p>
                </div>
              </div>
              
              {reservation.status === 'pending' && (
                <div className="flex gap-2 mb-4">
                  <Button
                    size="sm"
                    onClick={() => handleStatusUpdate(reservation.id, 'confirmed')}
                    className="bg-green-600 hover:bg-green-700"
                  >
                    <Check className="h-4 w-4 mr-1" />
                    Approve
                  </Button>
                  <Button
                    size="sm"
                    variant="destructive"
                    onClick={() => handleStatusUpdate(reservation.id, 'rejected')}
                  >
                    <X className="h-4 w-4 mr-1" />
                    Reject
                  </Button>
                </div>
              )}

              <Dialog>
                <DialogTrigger>
                  <Button variant="outline" size="sm">
                    <Eye className="h-4 w-4 mr-1" />
                    View Details
                  </Button>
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
                      <h3 className="font-semibold text-sm mb-1">Voyage Details</h3>
                      <p className="text-gray-700">{reservation.voyage?.title}</p>
                      <p className="text-sm text-gray-500">
                        {reservation.voyage?.start_date && format(new Date(reservation.voyage.start_date), 'PPP')} - 
                        {reservation.voyage?.end_date && format(new Date(reservation.voyage.end_date), 'PPP')}
                      </p>
                    </div>
                    
                    <div>
                      <h3 className="font-semibold text-sm mb-1">Special Requests</h3>
                      <p className="text-gray-700">{reservation.special_requests || 'None'}</p>
                    </div>
                    
                    <div>
                      <h3 className="font-semibold text-sm mb-1">Passenger Details</h3>
                      {reservation.passenger_details && reservation.passenger_details.length > 0 ? (
                        <div className="space-y-3">
                          {reservation.passenger_details.map((passenger, idx) => (
                            <div key={idx} className="p-3 bg-gray-50 rounded-lg">
                              <p className="font-medium text-sm">{passenger.full_name || 'Unnamed'}</p>
                              <div className="grid grid-cols-2 gap-2 mt-1 text-sm">
                                <p className="text-gray-600">
                                  <span className="text-xs text-gray-400">Passport:</span> {passenger.passport_number || 'N/A'}
                                </p>
                                <p className="text-gray-600">
                                  <span className="text-xs text-gray-400">DOB:</span> {passenger.date_of_birth || 'N/A'}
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
                      ) : (
                        <p className="text-gray-500 text-sm">No passenger details available</p>
                      )}
                    </div>
                    
                    {reservation.cancelled_at && (
                      <div>
                        <h3 className="font-semibold text-sm mb-1">Cancellation Info</h3>
                        <p className="text-red-600 text-sm">
                          Cancelled on: {format(new Date(reservation.cancelled_at), 'PPP')}
                        </p>
                        {reservation.cancellation_reason && (
                          <p className="text-gray-700 text-sm mt-1">
                            Reason: {reservation.cancellation_reason}
                          </p>
                        )}
                      </div>
                    )}
                    
                    <div>
                      <h3 className="font-semibold text-sm mb-1">Payment Summary</h3>
                      <p className="text-gray-700">Total Amount: <span className="font-bold text-green-600">${reservation.total_price}</span></p>
                      <p className="text-gray-700">Number of Travelers: {reservation.number_of_people}</p>
                    </div>
                  </div>
                </DialogContent>
              </Dialog>
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  );
};

export default ReservationsManagement;