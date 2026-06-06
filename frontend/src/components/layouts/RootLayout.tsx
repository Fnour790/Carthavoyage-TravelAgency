// src/components/layouts/RootLayout.tsx
import React from 'react';
import { Outlet, Link, useNavigate, useLocation } from 'react-router-dom';
import { useAuth } from '../../contexts/AuthContext';
import { Button } from '../ui/button';
import { LogOut, Briefcase, LayoutDashboard, Compass, Calendar, Users, MapPin } from 'lucide-react';

const RootLayout: React.FC = () => {
  const { user, logout } = useAuth();
  const navigate = useNavigate();
  const location = useLocation();

  const handleLogout = () => {
    logout();
    localStorage.clear();
    navigate('/login');
  };

  // Don't show navigation on login/register pages
  if (location.pathname === '/login' || location.pathname === '/register') {
    return (
      <div className="min-h-screen bg-gradient-to-br from-slate-50 to-slate-100">
        <main>
          <Outlet />
        </main>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-slate-50 to-slate-100">
      <nav className="bg-white shadow-sm border-b sticky top-0 z-50">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex justify-between h-16">
            <div className="flex items-center">
              <Link to="/" className="flex items-center space-x-2 hover:opacity-80 transition-opacity">
                <Briefcase className="h-8 w-8 text-blue-600" />
                <span className="font-bold text-xl bg-gradient-to-r from-blue-600 to-indigo-600 bg-clip-text text-transparent">
                  VoyageHub
                </span>
              </Link>
            </div>
            
            <div className="flex items-center space-x-4">
              {user && (
                <>
                  <div className="hidden md:flex items-center space-x-1">
                    <span className="text-sm text-gray-600">
                      Welcome, <span className="font-semibold text-gray-900">{user.name}</span>
                    </span>
                    <span className="text-xs px-2 py-1 rounded-full bg-blue-100 text-blue-700 ml-2">
                      {user.role === 'admin' ? 'Administrator' : 'Traveler'}
                    </span>
                  </div>
                  <Button variant="outline" size="sm" onClick={handleLogout} className="hover:bg-red-50 hover:text-red-600 hover:border-red-200 transition-colors">
                    <LogOut className="h-4 w-4 mr-2" />
                    Logout
                  </Button>
                </>
              )}
            </div>
          </div>
        </div>
      </nav>
      
      {/* Quick navigation menu for mobile/desktop */}
      {user && (
        <div className="bg-white border-b shadow-sm">
          <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div className="flex space-x-6 overflow-x-auto py-3">
              <Link 
                to="/dashboard" 
                className="flex items-center space-x-2 text-sm font-medium text-gray-600 hover:text-blue-600 transition-colors whitespace-nowrap"
              >
                <LayoutDashboard className="h-4 w-4" />
                <span>Dashboard</span>
              </Link>
              
              {user.role === 'client' && (
                <>
                  <Link 
                    to="/dashboard/client/voyages" 
                    className="flex items-center space-x-2 text-sm font-medium text-gray-600 hover:text-blue-600 transition-colors whitespace-nowrap"
                  >
                    <Compass className="h-4 w-4" />
                    <span>Explore</span>
                  </Link>
                  <Link 
                    to="/dashboard/client/reservations" 
                    className="flex items-center space-x-2 text-sm font-medium text-gray-600 hover:text-blue-600 transition-colors whitespace-nowrap"
                  >
                    <Calendar className="h-4 w-4" />
                    <span>My Bookings</span>
                  </Link>
                </>
              )}
              
              {user.role === 'admin' && (
                <>
                  <Link 
                    to="/dashboard/admin/voyages" 
                    className="flex items-center space-x-2 text-sm font-medium text-gray-600 hover:text-blue-600 transition-colors whitespace-nowrap"
                  >
                    <MapPin className="h-4 w-4" />
                    <span>Manage Voyages</span>
                  </Link>
                  <Link 
                    to="/dashboard/admin/reservations" 
                    className="flex items-center space-x-2 text-sm font-medium text-gray-600 hover:text-blue-600 transition-colors whitespace-nowrap"
                  >
                    <Calendar className="h-4 w-4" />
                    <span>Manage Reservations</span>
                  </Link>
                  <Link 
                    to="/dashboard/admin/clients" 
                    className="flex items-center space-x-2 text-sm font-medium text-gray-600 hover:text-blue-600 transition-colors whitespace-nowrap"
                  >
                    <Users className="h-4 w-4" />
                    <span>Clients</span>
                  </Link>
                </>
              )}
            </div>
          </div>
        </div>
      )}
      
      <main className="py-6">
        <Outlet />
      </main>
    </div>
  );
};

export default RootLayout;