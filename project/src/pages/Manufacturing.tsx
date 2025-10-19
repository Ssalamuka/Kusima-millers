import React from 'react';
import { Play, Pause, Settings, AlertCircle } from 'lucide-react';

const Manufacturing: React.FC = () => {
  return (
    <div className="p-6">
      <div className="mb-6">
        <h1 className="text-2xl font-bold text-gray-900">Manufacturing</h1>
        <p className="text-gray-600">Monitor production lines and batch tracking</p>
      </div>

      {/* Production Lines */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6 mb-8">
        <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <div className="flex items-center justify-between mb-4">
            <h3 className="text-lg font-semibold text-gray-900">Mill Line 1</h3>
            <span className="px-2 py-1 bg-green-100 text-green-800 text-xs font-semibold rounded-full">
              Running
            </span>
          </div>
          <div className="space-y-3">
            <div className="flex justify-between">
              <span className="text-sm text-gray-600">Current Batch:</span>
              <span className="text-sm font-medium">#ML1-2024-001</span>
            </div>
            <div className="flex justify-between">
              <span className="text-sm text-gray-600">Progress:</span>
              <span className="text-sm font-medium">75%</span>
            </div>
            <div className="w-full bg-gray-200 rounded-full h-2">
              <div className="bg-green-600 h-2 rounded-full" style={{ width: '75%' }}></div>
            </div>
            <div className="flex gap-2 mt-4">
              <button className="flex-1 bg-red-500 text-white px-3 py-2 rounded text-sm hover:bg-red-600">
                <Pause className="w-4 h-4 inline mr-1" />
                Stop
              </button>
              <button className="px-3 py-2 border border-gray-300 rounded text-sm hover:bg-gray-50">
                <Settings className="w-4 h-4" />
              </button>
            </div>
          </div>
        </div>

        <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <div className="flex items-center justify-between mb-4">
            <h3 className="text-lg font-semibold text-gray-900">Mill Line 2</h3>
            <span className="px-2 py-1 bg-yellow-100 text-yellow-800 text-xs font-semibold rounded-full">
              Maintenance
            </span>
          </div>
          <div className="space-y-3">
            <div className="flex justify-between">
              <span className="text-sm text-gray-600">Last Batch:</span>
              <span className="text-sm font-medium">#ML2-2024-045</span>
            </div>
            <div className="flex justify-between">
              <span className="text-sm text-gray-600">Downtime:</span>
              <span className="text-sm font-medium">2.5 hours</span>
            </div>
            <div className="flex items-center text-yellow-600 text-sm">
              <AlertCircle className="w-4 h-4 mr-1" />
              Scheduled maintenance
            </div>
            <div className="flex gap-2 mt-4">
              <button className="flex-1 bg-green-500 text-white px-3 py-2 rounded text-sm hover:bg-green-600">
                <Play className="w-4 h-4 inline mr-1" />
                Start
              </button>
              <button className="px-3 py-2 border border-gray-300 rounded text-sm hover:bg-gray-50">
                <Settings className="w-4 h-4" />
              </button>
            </div>
          </div>
        </div>

        <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <div className="flex items-center justify-between mb-4">
            <h3 className="text-lg font-semibold text-gray-900">Mill Line 3</h3>
            <span className="px-2 py-1 bg-red-100 text-red-800 text-xs font-semibold rounded-full">
              Stopped
            </span>
          </div>
          <div className="space-y-3">
            <div className="flex justify-between">
              <span className="text-sm text-gray-600">Last Batch:</span>
              <span className="text-sm font-medium">#ML3-2024-032</span>
            </div>
            <div className="flex justify-between">
              <span className="text-sm text-gray-600">Downtime:</span>
              <span className="text-sm font-medium">6.2 hours</span>
            </div>
            <div className="flex items-center text-red-600 text-sm">
              <AlertCircle className="w-4 h-4 mr-1" />
              Equipment failure
            </div>
            <div className="flex gap-2 mt-4">
              <button className="flex-1 bg-green-500 text-white px-3 py-2 rounded text-sm hover:bg-green-600">
                <Play className="w-4 h-4 inline mr-1" />
                Start
              </button>
              <button className="px-3 py-2 border border-gray-300 rounded text-sm hover:bg-gray-50">
                <Settings className="w-4 h-4" />
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* Batch Tracking */}
      <div className="bg-white rounded-lg shadow-sm border border-gray-200">
        <div className="p-6 border-b border-gray-200">
          <h3 className="text-lg font-semibold text-gray-900">Current Batches</h3>
        </div>
        <div className="overflow-x-auto">
          <table className="w-full">
            <thead className="bg-gray-50">
              <tr>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Batch ID
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Product
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Input Material
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Expected Output
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Status
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Progress
                </th>
              </tr>
            </thead>
            <tbody className="bg-white divide-y divide-gray-200">
              <tr>
                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  #ML1-2024-001
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">Maize Flour</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">1,000 kg Maize</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">850 kg Flour</td>
                <td className="px-6 py-4 whitespace-nowrap">
                  <span className="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-blue-100 text-blue-800">
                    In Progress
                  </span>
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">75%</td>
              </tr>
              <tr>
                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  #ML2-2024-045
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">Wheat Flour</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">800 kg Wheat</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">720 kg Flour</td>
                <td className="px-6 py-4 whitespace-nowrap">
                  <span className="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-green-100 text-green-800">
                    Completed
                  </span>
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">100%</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
};

export default Manufacturing;