'use client'

import { useState } from 'react'

interface TripPlannerTabProps {
  bikeName: string
  bikeEngine: string
  bikeMileage: number
}

export default function TripPlannerTab({ bikeName, bikeEngine, bikeMileage }: TripPlannerTabProps) {
  const [distance, setDistance] = useState('')
  const [fuelPrice, setFuelPrice] = useState('102')
  const [result, setResult] = useState<{ fuel: string; cost: string } | null>(null)
  
  const [aiTripInput, setAiTripInput] = useState('')
  const [aiTripResult, setAiTripResult] = useState('')
  const [loading, setLoading] = useState(false)

  const calculateTripCost = () => {
    const dist = parseFloat(distance)
    const price = parseFloat(fuelPrice)

    if (!dist || !price || !bikeMileage) {
      alert('Please fill in all fields correctly.')
      return
    }

    const fuelNeeded = dist / bikeMileage
    const totalCost = fuelNeeded * price

    setResult({
      fuel: fuelNeeded.toFixed(1),
      cost: Math.round(totalCost).toLocaleString('en-IN')
    })
  }

  const generateAITripAdvice = async () => {
    if (!aiTripInput.trim()) return

    setLoading(true)
    setAiTripResult('Checking terrain data and mechanical requirements...')

    try {
      const response = await fetch('/api/ai/trip', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          userInput: aiTripInput,
          bikeName,
          bikeEngine,
          bikeMileage
        })
      })

      const data = await response.json()
      setAiTripResult(data.result || 'Unable to generate advice.')
    } catch {
      setAiTripResult('System Error: Could not reach the AI mainframe. Please try again later.')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div>
      <h3 className="font-display text-2xl font-bold mb-6 text-white">Long-Ride Cost Calculator</h3>
      <div className="bg-gray-800 rounded-xl p-6 border border-gray-700">
        <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
          <div>
            <label className="block text-gray-400 text-sm mb-2">Trip Distance (km)</label>
            <input
              type="number"
              value={distance}
              onChange={(e) => setDistance(e.target.value)}
              className="w-full bg-gray-900 border border-gray-600 rounded p-3 text-white"
              placeholder="e.g. 500"
            />
          </div>
          <div>
            <label className="block text-gray-400 text-sm mb-2">Fuel Price (₹/L)</label>
            <input
              type="number"
              value={fuelPrice}
              onChange={(e) => setFuelPrice(e.target.value)}
              className="w-full bg-gray-900 border border-gray-600 rounded p-3 text-white"
            />
          </div>
          <div>
            <label className="block text-gray-400 text-sm mb-2">Bike Mileage (km/L)</label>
            <input
              type="number"
              value={bikeMileage}
              readOnly
              className="w-full bg-gray-900 border border-gray-600 rounded p-3 text-white"
            />
            <p className="text-xs text-gray-500 mt-1">Based on selected bike spec</p>
          </div>
        </div>
        <button
          onClick={calculateTripCost}
          className="w-full bg-green-600 hover:bg-green-700 text-white font-bold py-3 rounded transition mb-6"
        >
          CALCULATE COST
        </button>

        {result && (
          <div className="bg-gray-900 rounded p-4 border-l-4 border-[#ff6b00] mb-6">
            <div className="flex justify-between items-center">
              <div>
                <p className="text-gray-400 text-sm">Estimated Fuel Needed</p>
                <p className="text-2xl font-bold text-white">{result.fuel} Liters</p>
              </div>
              <div className="text-right">
                <p className="text-gray-400 text-sm">Total Fuel Cost</p>
                <p className="text-3xl font-display font-bold text-[#ff6b00]">₹ {result.cost}</p>
              </div>
            </div>
          </div>
        )}

        {/* AI Trip Command */}
        <div className="border-t border-gray-700 pt-6">
          <h4 className="font-display text-xl font-bold text-white mb-2 flex items-center gap-2">
            <i className="fa-solid fa-route text-blue-500"></i> AI TRIP COMMAND
          </h4>
          <p className="text-gray-400 text-sm mb-4">
            Where are you headed? Get a mechanical checklist for your{' '}
            <span className="text-[#ff6b00]">{bikeName}</span> and route tips.
          </p>
          <div className="flex gap-2">
            <input
              type="text"
              value={aiTripInput}
              onChange={(e) => setAiTripInput(e.target.value)}
              className="flex-grow bg-gray-900 border border-gray-600 rounded p-3 text-white focus:border-blue-500 focus:outline-none"
              placeholder="E.g. Weekend ride to Coorg, hilly terrain..."
            />
            <button
              onClick={generateAITripAdvice}
              disabled={loading}
              className="bg-blue-600 hover:bg-blue-700 text-white font-bold px-6 rounded transition flex items-center gap-2 whitespace-nowrap disabled:opacity-50"
            >
              {loading ? (
                <>
                  <i className="fa-solid fa-circle-notch fa-spin"></i> PLANNING...
                </>
              ) : (
                <>✨ ADVISE</>
              )}
            </button>
          </div>
          {aiTripResult && (
            <div className="mt-4 p-4 bg-gray-900 rounded border border-gray-700 text-gray-300 text-sm leading-relaxed whitespace-pre-line">
              {aiTripResult}
            </div>
          )}
        </div>
      </div>
    </div>
  )
}
