// src/components/client/ClientDashboard.tsx
import React from 'react';
import { Routes, Route, Link, useLocation } from 'react-router-dom';
import { Compass, Calendar, Home, Star } from 'lucide-react';
import { cn } from '../../lib/utils';
import { Button } from '../ui/button';
import VoyagesList from './VoyagesList';
import VoyageDetails from './VoyageDetails';
import MyReservations from './MyReservations';

const ClientDashboard: React.FC = () => {
  const location = useLocation();

  const navigation = [
    { name: 'Explore Voyages', href: '/dashboard/client/voyages', icon: Compass },
    { name: 'My Reservations', href: '/dashboard/client/reservations', icon: Calendar },
  ];

  return (
    <div className="flex h-[calc(100vh-4rem)]">
      {/* Sidebar */}
      <aside className="w-64 bg-white border-r shadow-sm">
        <nav className="p-4 space-y-2">
          {navigation.map((item) => {
            const Icon = item.icon;
            return (
              <Link key={item.name} to={item.href}>
                <Button
                  variant={location.pathname === item.href ? 'default' : 'ghost'}
                  className={cn(
                    'w-full justify-start',
                    location.pathname === item.href && 'bg-blue-600 text-white hover:bg-blue-700'
                  )}
                >
                  <Icon className="mr-2 h-4 w-4" />
                  {item.name}
                </Button>
              </Link>
            );
          })}
        </nav>
      </aside>

      {/* Main content */}
      <main className="flex-1 overflow-auto bg-gray-50 p-6">
        <Routes>
          <Route path="voyages" element={<VoyagesList />} />
          <Route path="reservations" element={<MyReservations />} />
          <Route path="voyages/:id" element={<VoyageDetails />} />
          <Route index element={<VoyagesList />} />
        </Routes>
      </main>
    </div>
  );
};

export default ClientDashboard;