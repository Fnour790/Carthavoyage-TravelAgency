import React, { useState, useEffect } from 'react';
import { Plus, Edit, Trash2, Calendar, Users, DollarSign } from 'lucide-react';
import { voyageApi, destinationApi } from '../../services/api';
import type { Voyage, Destination } from '../../types';
import { Button } from '../ui/button';
import { Card, CardContent, CardHeader, CardTitle } from '../ui/card';
import { Badge } from '../ui/badge';
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogTrigger } from '../ui/dialog';
import { Input } from '../ui/input';
import { Label } from '../ui/label';
import { Textarea } from '../ui/textarea';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '../ui/select';
import { format } from 'date-fns';
import { fr } from 'date-fns/locale';

const VoyagesManagement: React.FC = () => {
  const [voyages, setVoyages] = useState<Voyage[]>([]);
  const [destinations, setDestinations] = useState<Destination[]>([]);
  const [isDialogOpen, setIsDialogOpen] = useState(false);
  const [editingVoyage, setEditingVoyage] = useState<Voyage | null>(null);
  const [formData, setFormData] = useState({
    destination_id: '',
    title: '',
    description: '',
    price: '',
    duration_days: '',
    start_date: '',
    end_date: '',
    total_spots: '',
    status: 'draft',
  });

  useEffect(() => {
    fetchVoyages();
    fetchDestinations();
  }, []);

  const fetchVoyages = async () => {
    try {
      const response = await voyageApi.getAll();
      setVoyages(response.data);
    } catch (error) {
      console.error('Error fetching voyages:', error);
    }
  };

  const fetchDestinations = async () => {
    try {
      const response = await destinationApi.getAll();
      setDestinations(response.data);
    } catch (error) {
      console.error('Error fetching destinations:', error);
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    try {
      if (editingVoyage) {
        await voyageApi.update(editingVoyage.id, formData);
      } else {
        await voyageApi.create(formData);
      }
      setIsDialogOpen(false);
      resetForm();
      fetchVoyages();
    } catch (error) {
      console.error('Error saving voyage:', error);
    }
  };

  const handleDelete = async (id: number) => {
    if (confirm('Are you sure you want to delete this voyage?')) {
      try {
        await voyageApi.delete(id);
        fetchVoyages();
      } catch (error) {
        console.error('Error deleting voyage:', error);
      }
    }
  };

  const handleEdit = (voyage: Voyage) => {
    setEditingVoyage(voyage);
    setFormData({
      destination_id: voyage.destination_id.toString(),
      title: voyage.title,
      description: voyage.description,
      price: voyage.price.toString(),
      duration_days: voyage.duration_days.toString(),
      start_date: voyage.start_date.split('T')[0],
      end_date: voyage.end_date.split('T')[0],
      total_spots: voyage.total_spots.toString(),
      status: voyage.status,
    });
    setIsDialogOpen(true);
  };

  const resetForm = () => {
    setEditingVoyage(null);
    setFormData({
      destination_id: '',
      title: '',
      description: '',
      price: '',
      duration_days: '',
      start_date: '',
      end_date: '',
      total_spots: '',
      status: 'draft',
    });
  };

  const getStatusColor = (status: string) => {
    const colors = {
      draft: 'bg-gray-500',
      published: 'bg-green-500',
      completed: 'bg-blue-500',
      cancelled: 'bg-red-500',
    };
    return colors[status as keyof typeof colors] || 'bg-gray-500';
  };

  return (
    <div>
      <div className="flex justify-between items-center mb-6">
        <h1 className="text-2xl font-bold">Manage Voyages</h1>
        <Dialog open={isDialogOpen} onOpenChange={setIsDialogOpen}>
          <DialogTrigger>
            <Button onClick={() => resetForm()}>
              <Plus className="mr-2 h-4 w-4" />
              Add Voyage
            </Button>
          </DialogTrigger>
          <DialogContent className="max-w-2xl max-h-[90vh] overflow-y-auto">
            <DialogHeader>
              <DialogTitle>{editingVoyage ? 'Edit Voyage' : 'Create Voyage'}</DialogTitle>
            </DialogHeader>
            <form onSubmit={handleSubmit} className="space-y-4">
              <div className="space-y-2">
                <Label>Destination</Label>
                <Select
                  value={formData.destination_id}
                  onValueChange={(value:any) => setFormData({ ...formData, destination_id: value })}
                >
                  <SelectTrigger>
                    <SelectValue placeholder="Select destination" />
                  </SelectTrigger>
                  <SelectContent>
                    {destinations.map((dest) => (
                      <SelectItem key={dest.id} value={dest.id.toString()}>
                        {dest.name} - {dest.city}, {dest.country}
                      </SelectItem>
                    ))}
                  </SelectContent>
                </Select>
              </div>
              <div className="space-y-2">
                <Label>Title</Label>
                <Input
                  value={formData.title}
                  onChange={(e) => setFormData({ ...formData, title: e.target.value })}
                  required
                />
              </div>
              <div className="space-y-2">
                <Label>Description</Label>
                <Textarea
                  value={formData.description}
                  onChange={(e:any) => setFormData({ ...formData, description: e.target.value })}
                  rows={4}
                  required
                />
              </div>
              <div className="grid grid-cols-2 gap-4">
                <div className="space-y-2">
                  <Label>Price ($)</Label>
                  <Input
                    type="number"
                    value={formData.price}
                    onChange={(e) => setFormData({ ...formData, price: e.target.value })}
                    required
                  />
                </div>
                <div className="space-y-2">
                  <Label>Duration (days)</Label>
                  <Input
                    type="number"
                    value={formData.duration_days}
                    onChange={(e) => setFormData({ ...formData, duration_days: e.target.value })}
                    required
                  />
                </div>
              </div>
              <div className="grid grid-cols-2 gap-4">
                <div className="space-y-2">
                  <Label>Start Date</Label>
                  <Input
                    type="date"
                    value={formData.start_date}
                    onChange={(e) => setFormData({ ...formData, start_date: e.target.value })}
                    required
                  />
                </div>
                <div className="space-y-2">
                  <Label>End Date</Label>
                  <Input
                    type="date"
                    value={formData.end_date}
                    onChange={(e) => setFormData({ ...formData, end_date: e.target.value })}
                    required
                  />
                </div>
              </div>
              <div className="grid grid-cols-2 gap-4">
                <div className="space-y-2">
                  <Label>Total Spots</Label>
                  <Input
                    type="number"
                    value={formData.total_spots}
                    onChange={(e) => setFormData({ ...formData, total_spots: e.target.value })}
                    required
                  />
                </div>
                <div className="space-y-2">
                  <Label>Status</Label>
                  <Select
                    value={formData.status}
                    onValueChange={(value:any) => setFormData({ ...formData, status: value })}
                  >
                    <SelectTrigger>
                      <SelectValue />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="draft">Draft</SelectItem>
                      <SelectItem value="published">Published</SelectItem>
                      <SelectItem value="completed">Completed</SelectItem>
                      <SelectItem value="cancelled">Cancelled</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
              </div>
              <Button type="submit" className="w-full">
                {editingVoyage ? 'Update' : 'Create'} Voyage
              </Button>
            </form>
          </DialogContent>
        </Dialog>
      </div>

      <div className="grid gap-4">
        {voyages.map((voyage) => (
          <Card key={voyage.id}>
            <CardHeader>
              <div className="flex justify-between items-start">
                <div>
                  <CardTitle className="text-xl">{voyage.title}</CardTitle>
                  <p className="text-sm text-gray-500 mt-1">
                    {voyage.destination?.name} - {voyage.destination?.city}, {voyage.destination?.country}
                  </p>
                </div>
                <div className="flex gap-2">
                  <Button variant="outline" size="sm" onClick={() => handleEdit(voyage)}>
                    <Edit className="h-4 w-4" />
                  </Button>
                  <Button variant="destructive" size="sm" onClick={() => handleDelete(voyage.id)}>
                    <Trash2 className="h-4 w-4" />
                  </Button>
                </div>
              </div>
            </CardHeader>
            <CardContent>
              <p className="text-gray-600 mb-4">{voyage.description}</p>
              <div className="flex flex-wrap gap-4">
                <div className="flex items-center gap-1 text-sm">
                  <DollarSign className="h-4 w-4 text-green-600" />
                  <span className="font-semibold">{voyage.price} USD</span>
                </div>
                <div className="flex items-center gap-1 text-sm">
                  <Calendar className="h-4 w-4 text-blue-600" />
                  <span>
                    {format(new Date(voyage.start_date), 'PPP', { locale: fr })} -{' '}
                    {format(new Date(voyage.end_date), 'PPP', { locale: fr })}
                  </span>
                </div>
                <div className="flex items-center gap-1 text-sm">
                  <Users className="h-4 w-4 text-purple-600" />
                  <span>{voyage.available_spots} / {voyage.total_spots} spots left</span>
                </div>
                <Badge className={getStatusColor(voyage.status)}>
                  {voyage.status}
                </Badge>
              </div>
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  );
};

export default VoyagesManagement;