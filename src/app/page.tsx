import BikeSelector from '@/components/BikeSelector'

export default function Home() {
  return (
    <main className="flex-grow">
      <BikeSelector />
      
      {/* Features Section */}
      <section className="py-16 px-4 max-w-7xl mx-auto">
        <h2 className="font-display text-3xl md:text-4xl font-bold text-center mb-12 text-white">
          WHY <span className="text-[#ff6b00]">MODMYRIDE</span>?
        </h2>
        
        <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
          <div className="bg-[#222222] rounded-xl p-6 border border-gray-800 text-center">
            <div className="w-16 h-16 bg-[#ff6b00]/20 rounded-full flex items-center justify-center mx-auto mb-4">
              <i className="fa-solid fa-wrench text-[#ff6b00] text-2xl"></i>
            </div>
            <h3 className="font-display text-xl font-bold text-white mb-2">Curated Parts</h3>
            <p className="text-gray-400 text-sm">
              Handpicked modifications and accessories specific to your bike model.
            </p>
          </div>
          
          <div className="bg-[#222222] rounded-xl p-6 border border-gray-800 text-center">
            <div className="w-16 h-16 bg-[#ff6b00]/20 rounded-full flex items-center justify-center mx-auto mb-4">
              <i className="fa-solid fa-microchip text-[#ff6b00] text-2xl"></i>
            </div>
            <h3 className="font-display text-xl font-bold text-white mb-2">AI-Powered</h3>
            <p className="text-gray-400 text-sm">
              Get personalized build suggestions and trip planning with our AI assistant.
            </p>
          </div>
          
          <div className="bg-[#222222] rounded-xl p-6 border border-gray-800 text-center">
            <div className="w-16 h-16 bg-[#ff6b00]/20 rounded-full flex items-center justify-center mx-auto mb-4">
              <i className="fa-solid fa-route text-[#ff6b00] text-2xl"></i>
            </div>
            <h3 className="font-display text-xl font-bold text-white mb-2">Trip Planner</h3>
            <p className="text-gray-400 text-sm">
              Calculate fuel costs and get mechanical checklists for your adventures.
            </p>
          </div>
        </div>
      </section>
      
      {/* Popular Brands */}
      <section className="py-16 px-4 bg-[#111111]">
        <div className="max-w-7xl mx-auto">
          <h2 className="font-display text-2xl font-bold text-center mb-8 text-white">
            POPULAR BRANDS
          </h2>
          <div className="flex flex-wrap justify-center gap-8 text-gray-500">
            <span className="text-lg hover:text-[#ff6b00] transition cursor-pointer">Royal Enfield</span>
            <span className="text-lg hover:text-[#ff6b00] transition cursor-pointer">KTM</span>
            <span className="text-lg hover:text-[#ff6b00] transition cursor-pointer">Yamaha</span>
            <span className="text-lg hover:text-[#ff6b00] transition cursor-pointer">Harley-Davidson</span>
            <span className="text-lg hover:text-[#ff6b00] transition cursor-pointer">Triumph</span>
            <span className="text-lg hover:text-[#ff6b00] transition cursor-pointer">BMW Motorrad</span>
            <span className="text-lg hover:text-[#ff6b00] transition cursor-pointer">Kawasaki</span>
          </div>
        </div>
      </section>
    </main>
  )
}
