import React from 'react';
import { Routes, Route, Link, useLocation } from 'react-router-dom';
import { MapPin, CalendarDays, Users } from 'lucide-react';
import { cn } from '../../lib/utils';
import { Button } from '../ui/button';
import VoyagesManagement from './VoyagesManagement';
import ReservationsManagement from './ReservationsManagement';
import ClientsManagement from './ClientsManagement';

const AdminDashboard: React.FC = () => {
  const location = useLocation();

  const navigation = [
    { name: 'Voyages', href: '/dashboard/admin/voyages', icon: MapPin },
    { name: 'Reservations', href: '/dashboard/admin/reservations', icon: CalendarDays },
    { name: 'Clients', href: '/dashboard/admin/clients', icon: Users },
  ];

  return (
    <div className="flex h-[calc(100vh-4rem)]">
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

      <main className="flex-1 overflow-auto bg-gray-50 p-6">
        <Routes>
          <Route path="voyages" element={<VoyagesManagement />} />
          <Route path="reservations" element={<ReservationsManagement />} />
          <Route path="clients" element={<ClientsManagement />} />
          <Route index element={<VoyagesManagement />} />
        </Routes>
      </main>
    </div>
  );
};

export default AdminDashboard;