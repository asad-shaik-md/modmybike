# ModMyRide - Motorcycle Modification Marketplace

A Next.js application for discovering motorcycle modifications, accessories, and planning trips.

## Features

- 🏍️ **Bike Selection** - Browse motorcycles by manufacturer and model
- 🔧 **Modifications** - Curated performance, comfort, and aesthetic mods
- 🎒 **Accessories** - Touring and protection accessories
- 👕 **Riding Gear** - Recommended safety gear
- 📍 **Trip Planner** - Calculate fuel costs for your journeys
- 🤖 **AI-Powered** - Get build suggestions and trip advice using Gemini AI

## Tech Stack

- **Frontend**: Next.js 15, React, TypeScript, Tailwind CSS
- **Backend**: Next.js API Routes
- **Database**: Supabase (PostgreSQL)
- **AI**: Google Gemini API

## Getting Started

### Prerequisites

- Node.js 18+
- npm
- Supabase account
- Google Gemini API key (optional, for AI features)

### 1. Install Dependencies

\`\`\`bash
npm install
\`\`\`

### 2. Set Up Supabase

1. Create a new project at [supabase.com](https://supabase.com)
2. Go to the SQL Editor in your Supabase dashboard
3. Run the schema file: Copy and paste the contents of \`supabase/schema.sql\`
4. Run the seed file: Copy and paste the contents of \`supabase/seed.sql\`

### 3. Configure Environment Variables

Update \`.env.local\` with your credentials:

\`\`\`env
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
NEXT_PUBLIC_GEMINI_API_KEY=your-gemini-api-key
\`\`\`

### 4. Run the Development Server

\`\`\`bash
npm run dev
\`\`\`

Open [http://localhost:3000](http://localhost:3000) in your browser.

## Project Structure

\`\`\`
modmybike/
├── src/
│   ├── app/
│   │   ├── api/           # API routes
│   │   ├── bike/[id]/     # Bike detail page
│   │   ├── layout.tsx     # Root layout
│   │   └── page.tsx       # Home page
│   ├── components/        # React components
│   ├── lib/supabase/      # Supabase clients
│   └── types/             # TypeScript types
├── supabase/
│   ├── schema.sql         # Database schema
│   └── seed.sql           # Seed data
└── .env.local             # Environment variables
\`\`\`

## License

MIT License - Demo Project
