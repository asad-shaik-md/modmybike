'use client'

import { useState } from 'react'
import Link from 'next/link'

export default function Navbar() {
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false)

  return (
    <nav className="bg-[#111111] border-b border-gray-800 sticky top-0 z-50">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex justify-between h-16 items-center">
          <Link href="/" className="flex items-center gap-2 cursor-pointer">
            <i className="fa-solid fa-motorcycle text-[#ff6b00] text-2xl"></i>
            <span className="font-display font-bold text-2xl text-white tracking-wider">
              MOD<span className="text-[#ff6b00]">MY</span>RIDE
            </span>
          </Link>
          <div className="hidden md:flex space-x-8">
            <a href="#selector" className="hover:text-[#ff6b00] transition text-gray-300">
              Select Bike
            </a>
            <a href="#mods" className="hover:text-[#ff6b00] transition text-gray-300">
              Modifications
            </a>
            <a href="#planner" className="hover:text-[#ff6b00] transition text-gray-300">
              Trip Planner
            </a>
          </div>
          <button
            className="md:hidden text-white"
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
          >
            <i className="fa-solid fa-bars text-xl"></i>
          </button>
        </div>
      </div>
      {/* Mobile Menu */}
      <div
        className={`${
          mobileMenuOpen ? 'block' : 'hidden'
        } md:hidden bg-[#222222] p-4 border-t border-gray-700`}
      >
        <a href="#selector" className="block py-2 hover:text-[#ff6b00] text-gray-300">
          Select Bike
        </a>
        <a href="#mods" className="block py-2 hover:text-[#ff6b00] text-gray-300">
          Modifications
        </a>
        <a href="#planner" className="block py-2 hover:text-[#ff6b00] text-gray-300">
          Trip Planner
        </a>
      </div>
    </nav>
  )
}
