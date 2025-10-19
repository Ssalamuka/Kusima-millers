import React from 'react';
import { BarChart3, TrendingUp, Download, Calendar } from 'lucide-react';

const Reports: React.FC = () => {
  return (
    <div className="p-6">
      <div className="flex justify-between items-center mb-6">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Reports & Analytics</h1>
          <p className="text-gray-600">Business intelligence and performance metrics</p>
        </div>
        <button className="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 flex items-center">
          <Download className="w-4 h-4 mr-2" />
          Export Report
        </button>
      </div>

      {/* Report Categories */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
        <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <div className="flex items-center mb-4">
            <div className="p-3 rounded-lg bg-blue-100">
              <BarChart3 className="w-6 h-6 text-blue-600" />
            </div>
            <div className="ml-4">
              <h3 className="text-lg font-semibold text-gray-900">Production Reports</h3>
              <p className="text-sm text-gray-600">Daily, weekly, monthly production</p>
            </div>
          </div>
          <div className="space-y-2">
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Daily Production Summary
            </button>
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Machine Efficiency Report
            </button>
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Batch Quality Analysis
            </button>
          </div>
        </div>

        <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <div className="flex items-center mb-4">
            <div className="p-3 rounded-lg bg-green-100">
              <TrendingUp className="w-6 h-6 text-green-600" />
            </div>
            <div className="ml-4">
              <h3 className="text-lg font-semibold text-gray-900">Sales Reports</h3>
              <p className="text-sm text-gray-600">Revenue and customer analytics</p>
            </div>
          </div>
          <div className="space-y-2">
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Sales Performance
            </button>
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Customer Analysis
            </button>
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Product Profitability
            </button>
          </div>
        </div>

        <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <div className="flex items-center mb-4">
            <div className="p-3 rounded-lg bg-purple-100">
              <Calendar className="w-6 h-6 text-purple-600" />
            </div>
            <div className="ml-4">
              <h3 className="text-lg font-semibold text-gray-900">Financial Reports</h3>
              <p className="text-sm text-gray-600">P&L, cash flow, expenses</p>
            </div>
          </div>
          <div className="space-y-2">
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Profit & Loss Statement
            </button>
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Cash Flow Report
            </button>
            <button className="w-full text-left p-2 hover:bg-gray-50 rounded text-sm">
              Expense Analysis
            </button>
          </div>
        </div>
      </div>

      {/* Key Metrics Dashboard */}
      <div className="bg-white rounded-lg shadow-sm border border-gray-200 mb-8">
        <div className="p-6 border-b border-gray-200">
          <h3 className="text-lg font-semibold text-gray-900">Key Performance Indicators</h3>
        </div>
        <div className="p-6">
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            <div className="text-center">
              <p className="text-3xl font-bold text-blue-600">2,450 kg</p>
              <p className="text-sm text-gray-600 mt-1">Daily Production</p>
              <p className="text-xs text-green-600 mt-1">+12% vs yesterday</p>
            </div>
            <div className="text-center">
              <p className="text-3xl font-bold text-green-600">98.2%</p>
              <p className="text-sm text-gray-600 mt-1">Quality Pass Rate</p>
              <p className="text-xs text-green-600 mt-1">+0.5% vs last week</p>
            </div>
            <div className="text-center">
              <p className="text-3xl font-bold text-purple-600">UGX 4.2M</p>
              <p className="text-sm text-gray-600 mt-1">Daily Revenue</p>
              <p className="text-xs text-green-600 mt-1">+8% vs last week</p>
            </div>
            <div className="text-center">
              <p className="text-3xl font-bold text-orange-600">85%</p>
              <p className="text-sm text-gray-600 mt-1">Machine Efficiency</p>
              <p className="text-xs text-red-600 mt-1">-2% vs last week</p>
            </div>
          </div>
        </div>
      </div>

      {/* Recent Reports */}
      <div className="bg-white rounded-lg shadow-sm border border-gray-200">
        <div className="p-6 border-b border-gray-200">
          <h3 className="text-lg font-semibold text-gray-900">Recent Reports</h3>
        </div>
        <div className="overflow-x-auto">
          <table className="w-full">
            <thead className="bg-gray-50">
              <tr>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Report Name
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Type
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Generated
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Period
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Status
                </th>
                <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Actions
                </th>
              </tr>
            </thead>
            <tbody className="bg-white divide-y divide-gray-200">
              <tr>
                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  Monthly Production Summary
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">Production</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">2024-01-15 09:30</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">Dec 2023</td>
                <td className="px-6 py-4 whitespace-nowrap">
                  <span className="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-green-100 text-green-800">
                    Ready
                  </span>
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <button className="text-blue-600 hover:text-blue-900 mr-3">View</button>
                  <button className="text-green-600 hover:text-green-900">Download</button>
                </td>
              </tr>
              <tr>
                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  Weekly Sales Analysis
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">Sales</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">2024-01-14 16:45</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">Week 2, 2024</td>
                <td className="px-6 py-4 whitespace-nowrap">
                  <span className="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-green-100 text-green-800">
                    Ready
                  </span>
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <button className="text-blue-600 hover:text-blue-900 mr-3">View</button>
                  <button className="text-green-600 hover:text-green-900">Download</button>
                </td>
              </tr>
              <tr>
                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  Quality Control Report
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">Quality</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">2024-01-13 11:20</td>
                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">Dec 2023</td>
                <td className="px-6 py-4 whitespace-nowrap">
                  <span className="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-yellow-100 text-yellow-800">
                    Processing
                  </span>
                </td>
                <td className="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <button className="text-gray-400 cursor-not-allowed mr-3">View</button>
                  <button className="text-gray-400 cursor-not-allowed">Download</button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
};

export default Reports;