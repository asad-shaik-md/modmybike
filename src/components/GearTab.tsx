import { Gear } from '@/types/database'

interface GearTabProps {
  gear: Gear[]
}

export default function GearTab({ gear }: GearTabProps) {
  return (
    <div>
      <h3 className="font-display text-2xl font-bold mb-6 text-white">Recommended Riding Gear</h3>
      <div className="bg-gray-900 rounded-xl p-6 border border-gray-800">
        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
          {gear.map((item) => (
            <div
              key={item.id}
              className="flex items-center bg-gray-800 p-4 rounded-lg border border-gray-700"
            >
              <div className="bg-[#222222] p-3 rounded-full text-[#ff6b00] mr-4">
                <i className={`fa-solid ${item.icon} text-xl`}></i>
              </div>
              <div className="flex-grow">
                <h4 className="font-bold text-white">{item.name}</h4>
                <p className="text-xs text-gray-400">{item.type}</p>
              </div>
              <div className="text-right">
                <p className="text-[#ff6b00] font-bold">₹{item.price.toLocaleString('en-IN')}</p>
                <a
                  href={item.link}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-xs text-blue-400 hover:underline"
                >
                  Buy
                </a>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  )
}
