'use client'

import { useState } from 'react'
import { Part } from '@/types/database'
import ProductCard from './ProductCard'

interface ModificationsTabProps {
  mods: Part[]
  bikeName: string
  bikeType: string
}

export default function ModificationsTab({ mods, bikeName, bikeType }: ModificationsTabProps) {
  const [filter, setFilter] = useState('all')
  const [aiInput, setAiInput] = useState('')
  const [aiResult, setAiResult] = useState('')
  const [loading, setLoading] = useState(false)

  const filteredMods = filter === 'all' 
    ? mods 
    : mods.filter(mod => mod.category === filter)

  const generateAIBuild = async () => {
    if (!aiInput.trim()) return

    setLoading(true)
    setAiResult('Analyzing chassis geometry and compatibility matrix...')

    try {
      const response = await fetch('/api/ai/build', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          userInput: aiInput,
          bikeName,
          bikeType
        })
      })

      const data = await response.json()
      setAiResult(data.result || 'Unable to generate suggestions.')
    } catch {
      setAiResult('System Error: Could not reach the AI mainframe. Please try again later.')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div>
      <div className="flex justify-between items-center mb-6">
        <h3 className="font-display text-2xl font-bold text-white">Performance & Aesthetics</h3>
        <div className="flex gap-2">
          <select
            value={filter}
            onChange={(e) => setFilter(e.target.value)}
            className="bg-gray-800 text-sm border border-gray-700 rounded px-3 py-1 text-white"
          >
            <option value="all">All Categories</option>
            <option value="Performance">Performance</option>
            <option value="Aesthetics">Aesthetics</option>
            <option value="Comfort">Comfort</option>
          </select>
        </div>
      </div>

      {/* AI Build Architect Section */}
      <div className="bg-gradient-to-r from-gray-900 to-gray-800 rounded-xl p-6 border border-gray-700 mb-8 relative overflow-hidden group">
        <div className="absolute top-0 right-0 p-4 opacity-10 group-hover:opacity-20 transition">
          <i className="fa-solid fa-wand-magic-sparkles text-6xl text-[#ff6b00]"></i>
        </div>
        <h4 className="font-display text-xl font-bold text-white mb-2 flex items-center gap-2">
          <i className="fa-solid fa-microchip text-[#ff6b00]"></i> AI BUILD ARCHITECT
        </h4>
        <p className="text-gray-400 text-sm mb-4">
          Describe your dream style (e.g., &quot;Cyberpunk Cafe Racer&quot; or &quot;Vintage Desert Sled&quot;), 
          and our AI will suggest the perfect build.
        </p>
        <div className="flex gap-2">
          <input
            type="text"
            value={aiInput}
            onChange={(e) => setAiInput(e.target.value)}
            className="flex-grow bg-black/50 border border-gray-600 rounded p-3 text-white focus:border-[#ff6b00] focus:outline-none"
            placeholder="E.g. I want a dark, aggressive streetfighter look..."
          />
          <button
            onClick={generateAIBuild}
            disabled={loading}
            className="bg-[#ff6b00] hover:bg-orange-600 text-white font-bold px-6 rounded transition flex items-center gap-2 whitespace-nowrap disabled:opacity-50"
          >
            {loading ? (
              <>
                <i className="fa-solid fa-circle-notch fa-spin"></i> GENERATING...
              </>
            ) : (
              <>✨ GENERATE</>
            )}
          </button>
        </div>
        {aiResult && (
          <div className="mt-4 p-4 bg-black/30 rounded border border-gray-700 text-gray-300 text-sm leading-relaxed whitespace-pre-line">
            <p className="font-bold text-[#ff6b00] mb-2">Build Suggestion for {bikeName}:</p>
            {aiResult}
          </div>
        )}
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        {filteredMods.map((mod) => (
          <ProductCard key={mod.id} item={mod} />
        ))}
        {filteredMods.length === 0 && (
          <p className="text-gray-400 col-span-2">No modifications found for this filter.</p>
        )}
      </div>
    </div>
  )
}
