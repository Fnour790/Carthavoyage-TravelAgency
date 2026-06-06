// src/components/client/VoyagesList.tsx
import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { Search,  DollarSign, Users, MapPin } from 'lucide-react';
import { voyageApi } from '../../services/api';
import type { Voyage } from '../../types';
import { Button } from '../ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '../ui/card';
import { Input } from '../ui/input';
import { format } from 'date-fns';

const VoyagesList: React.FC = () => {
  const [voyages, setVoyages] = useState<Voyage[]>([]);
  const [filteredVoyages, setFilteredVoyages] = useState<Voyage[]>([]);
  const [searchTerm, setSearchTerm] = useState('');
  const [loading, setLoading] = useState(true);
  const navigate = useNavigate();

  useEffect(() => {
    fetchVoyages();
  }, []);

  useEffect(() => {
    filterVoyages();
  }, [searchTerm, voyages]);

  const fetchVoyages = async () => {
    try {
      const response = await voyageApi.getAll();
      setVoyages(response.data);
      setFilteredVoyages(response.data);
    } catch (error) {
      console.error('Error fetching voyages:', error);
    } finally {
      setLoading(false);
    }
  };

  const filterVoyages = () => {
    if (!searchTerm) {
      setFilteredVoyages(voyages);
    } else {
      const filtered = voyages.filter(
        (voyage) =>
          voyage.title.toLowerCase().includes(searchTerm.toLowerCase()) ||
          voyage.destination?.city.toLowerCase().includes(searchTerm.toLowerCase()) ||
          voyage.destination?.country.toLowerCase().includes(searchTerm.toLowerCase())
      );
      setFilteredVoyages(filtered);
    }
  };

  const handleBook = (voyageId: number) => {
    navigate(`/dashboard/client/voyages/${voyageId}`);
  };

  if (loading) {
    return (
      <div className="flex justify-center items-center h-64">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
      </div>
    );
  }

  return (
    <div>
      <div className="mb-6">
        <h1 className="text-2xl font-bold mb-4">Discover Amazing Journeys</h1>
        <div className="relative">
          <Search className="absolute left-3 top-2.5 h-4 w-4 text-gray-400" />
          <Input
            placeholder="Search by destination, city, or country..."
            className="pl-10"
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
          />
        </div>
      </div>

      <div className="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
        {filteredVoyages.map((voyage) => (
          <Card key={voyage.id} className="hover:shadow-lg transition-shadow">
            <CardHeader>
              <CardTitle className="text-xl">{voyage.title}</CardTitle>
              <div className="flex items-center gap-1 text-sm text-gray-500">
                <MapPin className="h-3 w-3" />
                <span>
                  {voyage.destination?.city}, {voyage.destination?.country}
                </span>
              </div>
            </CardHeader>
            <CardContent>
              <p className="text-gray-600 mb-4 line-clamp-2">{voyage.description}</p>
              
              <div className="space-y-2 mb-4">
                <div className="flex justify-between text-sm">
                  <span className="text-gray-500">Duration</span>
                  <span className="font-medium">{voyage.duration_days} days</span>
                </div>
                <div className="flex justify-between text-sm">
                  <span className="text-gray-500">Dates</span>
                  <span className="font-medium">
                    {format(new Date(voyage.start_date), 'MMM d')} -{' '}
                    {format(new Date(voyage.end_date), 'MMM d, yyyy')}
                  </span>
                </div>
                <div className="flex justify-between text-sm">
                  <span className="text-gray-500">Available Spots</span>
                  <span className="font-medium flex items-center gap-1">
                    <Users className="h-3 w-3" />
                    {voyage.available_spots} left
                  </span>
                </div>
              </div>

              <div className="flex justify-between items-center pt-4 border-t">
                <div className="flex items-center gap-1">
                  <DollarSign className="h-5 w-5 text-green-600" />
                  <span className="text-2xl font-bold text-green-600">{voyage.price}</span>
                  <span className="text-sm text-gray-500">/person</span>
                </div>
                <Button onClick={() => handleBook(voyage.id)}>
                  Book Now
                </Button>
              </div>
            </CardContent>
          </Card>
        ))}
      </div>

      {filteredVoyages.length === 0 && (
        <div className="text-center py-12">
          <p className="text-gray-500">No voyages found matching your search.</p>
        </div>
      )}
    </div>
  );
};

export default VoyagesList;