export default function Footer() {
  return (
    <footer className="bg-[#111111] border-t border-gray-800 py-8 mt-auto">
      <div className="max-w-7xl mx-auto px-4 text-center">
        <p className="text-[#ff6b00] font-display font-bold text-xl mb-2">MODMYRIDE</p>
        <p className="text-gray-500 text-sm mb-4">
          The ultimate motorcycle modification marketplace.
        </p>
        <div className="flex justify-center gap-4 text-gray-400 text-lg">
          <i className="fa-brands fa-instagram hover:text-white cursor-pointer transition"></i>
          <i className="fa-brands fa-youtube hover:text-white cursor-pointer transition"></i>
          <i className="fa-brands fa-twitter hover:text-white cursor-pointer transition"></i>
        </div>
        <p className="text-gray-600 text-xs mt-6">&copy; 2026 ModMyRide. Demo Project.</p>
      </div>
    </footer>
  )
}
