import { NextRequest, NextResponse } from 'next/server'
import { createClient } from '@/lib/supabase/server'

export async function GET(
  request: NextRequest,
  { params }: { params: Promise<{ id: string }> }
) {
  const { id } = await params
  const supabase = await createClient()

  // Get bike details
  const { data: bike, error: bikeError } = await supabase
    .from('bikes')
    .select('*')
    .eq('id', id)
    .single()

  if (bikeError || !bike) {
    return NextResponse.json({ error: 'Bike not found' }, { status: 404 })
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
  let mods: unknown[] = []
  if (modIds.length > 0) {
    const { data: modsData } = await supabase
      .from('parts')
      .select('*')
      .in('id', modIds)
    mods = modsData || []
  }

  // Fetch accessories
  let accessories: unknown[] = []
  if (accIds.length > 0) {
    const { data: accsData } = await supabase
      .from('parts')
      .select('*')
      .in('id', accIds)
    accessories = accsData || []
  }

  return NextResponse.json({
    ...(bike as object),
    mods,
    accessories
  })
}
