import React from 'react';
import StatCard from '../components/StatCard';
import { 
  TrendingUp, 
  Package, 
  DollarSign, 
  Users,
  Factory,
  AlertTriangle,
  CheckCircle,
  Clock
} from 'lucide-react';

const Dashboard: React.FC = () => {
  return (
    <div className="p-6">
      <div className="mb-6">
        <h1 className="text-2xl font-bold text-gray-900">Dashboard</h1>
        <p className="text-gray-600">Welcome to Kusima Millers ERP System</p>
      </div>

      {/* Stats Grid */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        <StatCard
          title="Daily Production"
          value="2,450 kg"
          change="+12% from yesterday"
          changeType="positive"
          icon={Factory}
          color="bg-blue-500"
        />
        <StatCard
          title="Total Sales"
          value="UGX 4.2M"
          change="+8% from last week"
          changeType="positive"
          icon={DollarSign}
          color="bg-green-500"
        />
        <StatCard
          title="Inventory Level"
          value="85%"
          change="Optimal level"
          changeType="neutral"
          icon={Package}
          color="bg-orange-500"
        />
        <StatCard
          title="Active Orders"
          value="23"
          change="5 pending delivery"
          changeType="neutral"
          icon={TrendingUp}
          color="bg-purple-500"
        />
      </div>

      {/* Production Status */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
        <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <h3 className="text-lg font-semibold text-gray-900 mb-4">Production Status</h3>
          <div className="space-y-4">
            <div className="flex items-center justify-between p-3 bg-green-50 rounded-lg">
              <div className="flex items-center">
                <CheckCircle className="w-5 h-5 text-green-500 mr-3" />
                <span className="font-medium">Mill Line 1</span>
              </div>
              <span className="text-green-600 font-semibold">Running</span>
            </div>
            <div className="flex items-center justify-between p-3 bg-yellow-50 rounded-lg">
              <div className="flex items-center">
                <Clock className="w-5 h-5 text-yellow-500 mr-3" />
                <span className="font-medium">Mill Line 2</span>
              </div>
              <span className="text-yellow-600 font-semibold">Maintenance</span>
            </div>
            <div className="flex items-center justify-between p-3 bg-red-50 rounded-lg">
              <div className="flex items-center">
                <AlertTriangle className="w-5 h-5 text-red-500 mr-3" />
                <span className="font-medium">Mill Line 3</span>
              </div>
              <span className="text-red-600 font-semibold">Stopped</span>
            </div>
          </div>
        </div>

        <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <h3 className="text-lg font-semibold text-gray-900 mb-4">Recent Activities</h3>
          <div className="space-y-3">
            <div className="flex items-start space-x-3">
              <div className="w-2 h-2 bg-blue-500 rounded-full mt-2"></div>
              <div>
                <p className="text-sm font-medium text-gray-900">New purchase order created</p>
                <p className="text-xs text-gray-500">2 hours ago</p>
              </div>
            </div>
            <div className="flex items-start space-x-3">
              <div className="w-2 h-2 bg-green-500 rounded-full mt-2"></div>
              <div>
                <p className="text-sm font-medium text-gray-900">Quality check passed for Batch #1234</p>
                <p className="text-xs text-gray-500">4 hours ago</p>
              </div>
            </div>
            <div className="flex items-start space-x-3">
              <div className="w-2 h-2 bg-orange-500 rounded-full mt-2"></div>
              <div>
                <p className="text-sm font-medium text-gray-900">Low stock alert: Maize grain</p>
                <p className="text-xs text-gray-500">6 hours ago</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      {/* Quick Actions */}
      <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
        <h3 className="text-lg font-semibold text-gray-900 mb-4">Quick Actions</h3>
        <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
          <button className="p-4 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors">
            <Factory className="w-6 h-6 text-blue-500 mx-auto mb-2" />
            <span className="text-sm font-medium">Start Production</span>
          </button>
          <button className="p-4 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors">
            <Package className="w-6 h-6 text-green-500 mx-auto mb-2" />
            <span className="text-sm font-medium">Check Inventory</span>
          </button>
          <button className="p-4 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors">
            <TrendingUp className="w-6 h-6 text-purple-500 mx-auto mb-2" />
            <span className="text-sm font-medium">New Sale</span>
          </button>
          <button className="p-4 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors">
            <Users className="w-6 h-6 text-orange-500 mx-auto mb-2" />
            <span className="text-sm font-medium">Add Supplier</span>
          </button>
        </div>
      </div>
    </div>
  );
};

export default Dashboard;