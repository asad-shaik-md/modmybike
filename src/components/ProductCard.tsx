import { Part } from '@/types/database'

interface ProductCardProps {
  item: Part
}

export default function ProductCard({ item }: ProductCardProps) {
  const link = item.link || `https://www.amazon.in/s?k=${encodeURIComponent(item.name)}`

  return (
    <div className="bg-gray-800 rounded-lg overflow-hidden border border-gray-700 hover:border-[#ff6b00] transition group">
      <div className="h-40 overflow-hidden relative">
        <img
          src={item.image}
          alt={item.name}
          className="w-full h-full object-cover group-hover:scale-105 transition duration-500"
        />
        <div className="absolute top-2 right-2 bg-black/80 px-2 py-1 rounded text-xs font-bold text-white">
          {item.category || 'Accessory'}
        </div>
      </div>
      <div className="p-4">
        <h4 className="font-bold text-lg mb-1 leading-tight text-white">{item.name}</h4>
        <div className="flex justify-between items-center mt-3">
          <span className="text-[#ff6b00] font-display font-bold text-xl">
            ₹{item.price.toLocaleString('en-IN')}
          </span>
          <a
            href={link}
            target="_blank"
            rel="noopener noreferrer"
            className="bg-white text-black hover:bg-[#ff6b00] hover:text-white px-3 py-1 rounded text-sm font-bold transition"
          >
            BUY NOW
          </a>
        </div>
      </div>
    </div>
  )
}
