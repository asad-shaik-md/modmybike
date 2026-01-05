import { Part } from '@/types/database'
import ProductCard from './ProductCard'

interface AccessoriesTabProps {
  accessories: Part[]
}

export default function AccessoriesTab({ accessories }: AccessoriesTabProps) {
  return (
    <div>
      <h3 className="font-display text-2xl font-bold mb-6 text-white">Touring & Protection</h3>
      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        {accessories.map((acc) => (
          <ProductCard key={acc.id} item={acc} />
        ))}
        {accessories.length === 0 && (
          <p className="text-gray-400 col-span-2">No accessories available for this bike.</p>
        )}
      </div>
    </div>
  )
}
