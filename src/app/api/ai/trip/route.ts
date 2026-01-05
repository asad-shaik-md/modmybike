import { NextRequest, NextResponse } from 'next/server'

export async function POST(request: NextRequest) {
  const { userInput, bikeName, bikeEngine, bikeMileage } = await request.json()

  const apiKey = process.env.NEXT_PUBLIC_GEMINI_API_KEY

  if (!apiKey) {
    return NextResponse.json(
      { result: 'Error: API Key missing. AI features require configuration.' },
      { status: 500 }
    )
  }

  const prompt = `
    Role: Motorcycle Touring Expert & Mechanic.
    Context: User is riding a ${bikeName} (Engine: ${bikeEngine}cc, Mileage: ${bikeMileage}kmpl).
    Trip Plan: "${userInput}"
    Task: Provide a mechanical checklist specific to this bike model for this trip, and one strategic riding tip.
    Format:
    🔧 **Pre-Ride Check:** [Specific check for ${bikeName}]
    ⚠️ **Watch Out:** [Known issue/limitation of this bike for this terrain]
    🎒 **Pack:** [One essential item]
    Tone: Safety-focused, concise.
  `

  try {
    const response = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=${apiKey}`,
      {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify({
          contents: [{ parts: [{ text: prompt }] }]
        })
      }
    )

    if (!response.ok) {
      throw new Error('API call failed')
    }

    const data = await response.json()
    const result = data.candidates?.[0]?.content?.parts?.[0]?.text || 'No advice generated.'

    return NextResponse.json({ result })
  } catch (error) {
    console.error('Gemini API error:', error)
    return NextResponse.json(
      { result: 'System Error: Could not reach the AI mainframe. Please try again later.' },
      { status: 500 }
    )
  }
}
