'use client'

import { useState, useEffect } from 'react'
import { useRouter } from 'next/navigation'
import { createClient } from '@/lib/supabase/client'
import { Manufacturer, Bike } from '@/types/database'

export default function BikeSelector() {
  const router = useRouter()
  const [manufacturers, setManufacturers] = useState<Manufacturer[]>([])
  const [bikes, setBikes] = useState<Bike[]>([])
  const [selectedBrand, setSelectedBrand] = useState('')
  const [selectedModel, setSelectedModel] = useState('')
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetchManufacturers() {
      const supabase = createClient()
      const { data, error } = await supabase
        .from('manufacturers')
        .select('*')
        .order('name')
      
      if (error) {
        console.error('Error fetching manufacturers:', error)
      } else {
        setManufacturers(data || [])
      }
      setLoading(false)
    }
    fetchManufacturers()
  }, [])

  useEffect(() => {
    async function fetchBikes() {
      if (!selectedBrand) {
        setBikes([])
        return
      }

      const supabase = createClient()
      const { data, error } = await supabase
        .from('bikes')
        .select('*')
        .eq('manufacturer_id', selectedBrand)
        .order('name')
      
      if (error) {
        console.error('Error fetching bikes:', error)
      } else {
        setBikes(data || [])
      }
    }
    fetchBikes()
  }, [selectedBrand])

  const handleBrandChange = (e: React.ChangeEvent<HTMLSelectElement>) => {
    setSelectedBrand(e.target.value)
    setSelectedModel('')
  }

  const handleModelChange = (e: React.ChangeEvent<HTMLSelectElement>) => {
    setSelectedModel(e.target.value)
  }

  const handleStartModding = () => {
    if (selectedModel) {
      router.push(`/bike/${selectedModel}`)
    }
  }

  return (
    <header
      className="relative bg-cover bg-center bg-no-repeat bg-fixed py-20"
      id="selector"
      style={{
        backgroundImage:
          "url('https://images.unsplash.com/photo-1558981403-c5f9899a28bc?q=80&w=2070&auto=format&fit=crop')",
      }}
    >
      <div className="absolute inset-0 bg-black/70"></div>
      <div className="relative max-w-7xl mx-auto px-4 text-center z-10">
        <h1 className="font-display text-4xl md:text-6xl font-bold mb-4 text-white">
          CUSTOMIZE YOUR MACHINE
        </h1>
        <p className="text-gray-300 text-lg mb-8">
          Find the best parts, accessories, and gear for your ride.
        </p>

        <div className="glass-panel p-6 rounded-xl max-w-3xl mx-auto shadow-2xl">
          <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div className="text-left">
              <label className="block text-xs text-[#ff6b00] uppercase font-bold mb-1">
                Manufacturer
              </label>
              <select
                value={selectedBrand}
                onChange={handleBrandChange}
                className="w-full bg-gray-800 border border-gray-700 rounded p-3 text-white focus:outline-none focus:border-[#ff6b00] transition"
                disabled={loading}
              >
                <option value="">Select Brand</option>
                {manufacturers.map((manufacturer) => (
                  <option key={manufacturer.id} value={manufacturer.id}>
                    {manufacturer.name}
                  </option>
                ))}
              </select>
            </div>
            <div className="text-left">
              <label className="block text-xs text-[#ff6b00] uppercase font-bold mb-1">
                Model
              </label>
              <select
                value={selectedModel}
                onChange={handleModelChange}
                className="w-full bg-gray-800 border border-gray-700 rounded p-3 text-white focus:outline-none focus:border-[#ff6b00] transition"
                disabled={!selectedBrand}
              >
                <option value="">Select Model</option>
                {bikes.map((bike) => (
                  <option key={bike.id} value={bike.id}>
                    {bike.name}
                  </option>
                ))}
              </select>
            </div>
            <div className="flex items-end">
              <button
                onClick={handleStartModding}
                disabled={!selectedModel}
                className="w-full bg-[#ff6b00] hover:bg-orange-600 text-white font-bold py-3 rounded transition shadow-lg disabled:opacity-50 disabled:cursor-not-allowed"
              >
                START MODDING
              </button>
            </div>
          </div>
        </div>
      </div>
    </header>
  )
}
