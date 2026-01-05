import { NextRequest, NextResponse } from 'next/server'

export async function POST(request: NextRequest) {
  const { userInput, bikeName, bikeType } = await request.json()

  const apiKey = process.env.NEXT_PUBLIC_GEMINI_API_KEY

  if (!apiKey) {
    return NextResponse.json(
      { result: 'Error: API Key missing. AI features require configuration.' },
      { status: 500 }
    )
  }

  const prompt = `
    Role: Expert Motorcycle Customizer.
    Context: User owns a ${bikeName} (Type: ${bikeType}).
    User Request: "${userInput}"
    Task: Suggest 3 specific modifications to achieve this look/functionality for this specific bike model. 
    Format: 
    1. [Mod Name] - [Why it fits the style]
    2. [Mod Name] - [Why it fits]
    3. [Mod Name] - [Why it fits]
    Tone: Professional, enthusiastic, mechanic-style. Keep it brief.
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
    const result = data.candidates?.[0]?.content?.parts?.[0]?.text || 'No suggestions generated.'

    return NextResponse.json({ result: result.replace(/\*/g, '') })
  } catch (error) {
    console.error('Gemini API error:', error)
    return NextResponse.json(
      { result: 'System Error: Could not reach the AI mainframe. Please try again later.' },
      { status: 500 }
    )
  }
}
