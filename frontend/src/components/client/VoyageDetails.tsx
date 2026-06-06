// src/components/client/VoyageDetails.tsx
import React, { useState, useEffect } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { Calendar, DollarSign, Users, Clock, Check, X, ArrowLeft, Loader2 } from 'lucide-react';
import { voyageApi } from '../../services/api';
import type { Voyage } from '../../types';
import { Button } from '../ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '../ui/card';
import { Badge } from '../ui/badge';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '../ui/tabs';
import { format } from 'date-fns';
import BookingForm from './BookingForm';

const VoyageDetails: React.FC = () => {
  const { id } = useParams<{ id: string }>();
  const [voyage, setVoyage] = useState<Voyage | null>(null);
  const [loading, setLoading] = useState(true);
  const [showBooking, setShowBooking] = useState(false);
  const navigate = useNavigate();

  useEffect(() => {
    if (id) {
      fetchVoyageDetails();
    }
  }, [id]);

  // Helper function to parse services (handles both array and JSON string)
  const parseServices = (services: any): string[] => {
    if (!services) return [];
    
    // If it's already an array, return it
    if (Array.isArray(services)) return services;
    
    // If it's a string, try to parse it as JSON
    if (typeof services === 'string') {
      try {
        const parsed = JSON.parse(services);
        return Array.isArray(parsed) ? parsed : [];
      } catch (e) {
        console.error('Error parsing services:', e);
        return [];
      }
    }
    
    // If it's an object, try to convert to array
    if (typeof services === 'object') {
      return Object.values(services).filter(item => typeof item === 'string');
    }
    
    return [];
  };

  const fetchVoyageDetails = async () => {
    try {
      setLoading(true);
      const response = await voyageApi.getById(parseInt(id!));
      const voyageData = response.data;
      
      // Parse services if they're strings
      const parsedVoyage = {
        ...voyageData,
        included_services: parseServices(voyageData.included_services),
        excluded_services: parseServices(voyageData.excluded_services),
      };
      
      setVoyage(parsedVoyage);
    } catch (error) {
      console.error('Error fetching voyage details:', error);
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <div className="flex justify-center items-center h-64">
        <Loader2 className="h-8 w-8 animate-spin text-blue-600" />
      </div>
    );
  }

  if (!voyage) {
    return (
      <div className="text-center py-12">
        <p className="text-gray-500">Voyage not found</p>
        <Button onClick={() => navigate('/dashboard/client/voyages')} className="mt-4">
          Back to Voyages
        </Button>
      </div>
    );
  }

  if (showBooking) {
    return <BookingForm voyage={voyage} onBack={() => setShowBooking(false)} />;
  }

  // Get the parsed services
  const includedServices = parseServices(voyage.included_services);
  const excludedServices = parseServices(voyage.excluded_services);

  return (
    <div className="max-w-4xl mx-auto">
      <Button variant="ghost" onClick={() => navigate('/dashboard/client/voyages')} className="mb-4">
        <ArrowLeft className="h-4 w-4 mr-2" />
        Back to Voyages
      </Button>

      <Card>
        <CardHeader>
          <div className="flex justify-between items-start">
            <div>
              <CardTitle className="text-3xl mb-2">{voyage.title}</CardTitle>
              <p className="text-gray-500">
                {voyage.destination?.city}, {voyage.destination?.country}
              </p>
            </div>
            <Badge variant={voyage.available_spots > 0 ? 'default' : 'destructive'}>
              {voyage.available_spots > 0 ? `${voyage.available_spots} spots left` : 'Sold Out'}
            </Badge>
          </div>
        </CardHeader>
        <CardContent>
          <Tabs defaultValue="overview" className="space-y-4">
            <TabsList>
              <TabsTrigger value="overview">Overview</TabsTrigger>
              <TabsTrigger value="details">Details</TabsTrigger>
              <TabsTrigger value="included">What's Included</TabsTrigger>
            </TabsList>

            <TabsContent value="overview" className="space-y-4">
              <p className="text-gray-700 leading-relaxed">{voyage.description}</p>
              
              <div className="grid grid-cols-2 gap-4 pt-4">
                <div className="flex items-center gap-2">
                  <Calendar className="h-5 w-5 text-blue-600" />
                  <div>
                    <p className="text-sm text-gray-500">Duration</p>
                    <p className="font-medium">{voyage.duration_days} days</p>
                  </div>
                </div>
                <div className="flex items-center gap-2">
                  <Clock className="h-5 w-5 text-blue-600" />
                  <div>
                    <p className="text-sm text-gray-500">Dates</p>
                    <p className="font-medium">
                      {voyage.start_date && format(new Date(voyage.start_date), 'PPP')} -{' '}
                      {voyage.end_date && format(new Date(voyage.end_date), 'PPP')}
                    </p>
                  </div>
                </div>
                <div className="flex items-center gap-2">
                  <Users className="h-5 w-5 text-blue-600" />
                  <div>
                    <p className="text-sm text-gray-500">Available Spots</p>
                    <p className="font-medium">{voyage.available_spots} / {voyage.total_spots}</p>
                  </div>
                </div>
                <div className="flex items-center gap-2">
                  <DollarSign className="h-5 w-5 text-green-600" />
                  <div>
                    <p className="text-sm text-gray-500">Price</p>
                    <p className="text-2xl font-bold text-green-600">${voyage.price}</p>
                    <p className="text-xs text-gray-500">per person</p>
                  </div>
                </div>
              </div>
            </TabsContent>

            <TabsContent value="details">
              <div className="space-y-4">
                <h3 className="font-semibold text-lg">Itinerary</h3>
                <p className="text-gray-700">
                  Day-by-day itinerary details would be displayed here...
                </p>
              </div>
            </TabsContent>

            <TabsContent value="included">
              <div className="grid md:grid-cols-2 gap-6">
                <div>
                  <h3 className="font-semibold text-lg mb-3 flex items-center gap-2">
                    <Check className="h-5 w-5 text-green-600" />
                    Included
                  </h3>
                  {includedServices.length > 0 ? (
                    <ul className="space-y-2">
                      {includedServices.map((service, idx) => (
                        <li key={idx} className="flex items-center gap-2 text-sm">
                          <Check className="h-4 w-4 text-green-600 flex-shrink-0" />
                          <span>{service}</span>
                        </li>
                      ))}
                    </ul>
                  ) : (
                    <p className="text-gray-500 text-sm">No included services listed</p>
                  )}
                </div>
                <div>
                  <h3 className="font-semibold text-lg mb-3 flex items-center gap-2">
                    <X className="h-5 w-5 text-red-600" />
                    Not Included
                  </h3>
                  {excludedServices.length > 0 ? (
                    <ul className="space-y-2">
                      {excludedServices.map((service, idx) => (
                        <li key={idx} className="flex items-center gap-2 text-sm">
                          <X className="h-4 w-4 text-red-600 flex-shrink-0" />
                          <span>{service}</span>
                        </li>
                      ))}
                    </ul>
                  ) : (
                    <p className="text-gray-500 text-sm">No excluded services listed</p>
                  )}
                </div>
              </div>
            </TabsContent>
          </Tabs>

          <div className="mt-6 pt-6 border-t">
            <Button
              size="lg"
              className="w-full"
              onClick={() => setShowBooking(true)}
              disabled={voyage.available_spots === 0}
            >
              {voyage.available_spots > 0 ? 'Proceed to Booking' : 'Sold Out'}
            </Button>
          </div>
        </CardContent>
      </Card>
    </div>
  );
};

export default VoyageDetails;