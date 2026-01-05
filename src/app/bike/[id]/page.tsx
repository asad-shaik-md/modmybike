import { createClient } from '@/lib/supabase/server'
import { notFound } from 'next/navigation'
import BikeDashboard from '@/components/BikeDashboard'
import { BikeWithParts, Part, Gear } from '@/types/database'

interface BikePageProps {
  params: Promise<{ id: string }>
}

export default async function BikePage({ params }: BikePageProps) {
  const { id } = await params
  const supabase = await createClient()

  // Get bike details
  const { data: bike, error: bikeError } = await supabase
    .from('bikes')
    .select('*')
    .eq('id', id)
    .single()

  if (bikeError || !bike) {
    notFound()
  }

  // Get bike parts (mods)
  const { data: bikeMods } = await supabase
    .from('bike_parts')
    .select('part_id')
    .eq('bike_id', id)
    .eq('part_type', 'mod')

  const modIds = (bikeMods as { part_id: string }[] | null)?.map(bp => bp.part_id) || []

  // Get bike parts (accessories)
  const { data: bikeAccs } = await supabase
    .from('bike_parts')
    .select('part_id')
    .eq('bike_id', id)
    .eq('part_type', 'accessory')

  const accIds = (bikeAccs as { part_id: string }[] | null)?.map(bp => bp.part_id) || []

  // Fetch mods
  let mods: Part[] = []
  if (modIds.length > 0) {
    const { data: modsData } = await supabase
      .from('parts')
      .select('*')
      .in('id', modIds)
    mods = (modsData || []) as Part[]
  }

  // Fetch accessories
  let accessories: Part[] = []
  if (accIds.length > 0) {
    const { data: accsData } = await supabase
      .from('parts')
      .select('*')
      .in('id', accIds)
    accessories = (accsData || []) as Part[]
  }

  // Fetch gear
  const { data: gear } = await supabase
    .from('gear')
    .select('*')
    .order('name')

  const bikeWithParts = {
    ...(bike as object),
    mods,
    accessories
  } as BikeWithParts

  return <BikeDashboard bike={bikeWithParts} gear={(gear || []) as Gear[]} />
}
