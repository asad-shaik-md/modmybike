'use client'

import { useState } from 'react'
import { BikeWithParts, Gear } from '@/types/database'
import ModificationsTab from './ModificationsTab'
import AccessoriesTab from './AccessoriesTab'
import GearTab from './GearTab'
import TripPlannerTab from './TripPlannerTab'

interface BikeDashboardProps {
  bike: BikeWithParts
  gear: Gear[]
}

type TabType = 'mods' | 'accessories' | 'gear' | 'planner'

export default function BikeDashboard({ bike, gear }: BikeDashboardProps) {
  const [activeTab, setActiveTab] = useState<TabType>('mods')

  const tabs: { id: TabType; label: string }[] = [
    { id: 'mods', label: 'Modifications' },
    { id: 'accessories', label: 'Accessories' },
    { id: 'gear', label: 'Riding Gear' },
    { id: 'planner', label: 'Trip Planner' }
  ]

  return (
    <main className="flex-grow max-w-7xl mx-auto px-4 py-8 w-full">
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8 mb-12">
        {/* Bike Image & Stats */}
        <div className="lg:col-span-1">
          <div className="bg-[#222222] rounded-xl overflow-hidden shadow-lg border border-gray-800 sticky top-24">
            <div className="relative h-64 bg-gray-900">
              <img
                src={bike.image}
                alt={bike.name}
                className="w-full h-full object-cover"
              />
              <div className="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-black to-transparent p-4">
                <h2 className="font-display text-3xl font-bold text-white">{bike.name}</h2>
                <p className="text-[#ff6b00] font-medium">{bike.type}</p>
              </div>
            </div>
            <div className="p-6 space-y-4">
              <div className="flex justify-between border-b border-gray-700 pb-2">
                <span className="text-gray-400">Engine</span>
                <span className="font-bold text-white">{bike.engine} cc</span>
              </div>
              <div className="flex justify-between border-b border-gray-700 pb-2">
                <span className="text-gray-400">Power</span>
                <span className="font-bold text-white">{bike.power} BHP</span>
              </div>
              <div className="flex justify-between border-b border-gray-700 pb-2">
                <span className="text-gray-400">Mileage (Avg)</span>
                <span className="font-bold text-white">{bike.mileage} kmpl</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-400">Weight</span>
                <span className="font-bold text-white">{bike.weight} kg</span>
              </div>
            </div>
          </div>
        </div>

        {/* Tabs & Content */}
        <div className="lg:col-span-2">
          {/* Tab Navigation */}
          <div className="flex overflow-x-auto border-b border-gray-700 mb-6 gap-6">
            {tabs.map((tab) => (
              <button
                key={tab.id}
                onClick={() => setActiveTab(tab.id)}
                className={`pb-2 px-1 whitespace-nowrap font-medium transition ${
                  activeTab === tab.id
                    ? 'border-b-2 border-[#ff6b00] text-[#ff6b00]'
                    : 'text-gray-400 hover:text-white'
                }`}
              >
                {tab.label}
              </button>
            ))}
          </div>

          {/* Tab Content */}
          {activeTab === 'mods' && (
            <ModificationsTab
              mods={bike.mods}
              bikeName={bike.name}
              bikeType={bike.type}
            />
          )}
          {activeTab === 'accessories' && (
            <AccessoriesTab accessories={bike.accessories} />
          )}
          {activeTab === 'gear' && <GearTab gear={gear} />}
          {activeTab === 'planner' && (
            <TripPlannerTab
              bikeName={bike.name}
              bikeEngine={bike.engine}
              bikeMileage={bike.mileage}
            />
          )}
        </div>
      </div>
    </main>
  )
}
