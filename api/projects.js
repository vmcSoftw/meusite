import { neon } from '@neondatabase/serverless';

export default async function handler(req, res) {
  if (req.method !== 'GET') {
    res.setHeader('Allow', 'GET');
    return res.status(405).json({ error: 'Método não permitido' });
  }
  if (!process.env.DATABASE_URL) {
    return res.status(503).json({ error: 'Serviço temporariamente indisponível' });
  }
  try {
    const sql = neon(process.env.DATABASE_URL);
    const projects = await sql`
      SELECT slug, category, title, description, tags
      FROM portfolio_projects WHERE published = true
      ORDER BY position, slug
    `;
    res.setHeader('Cache-Control', 'public, s-maxage=300, stale-while-revalidate=600');
    return res.status(200).json({ projects });
  } catch {
    return res.status(503).json({ error: 'Serviço temporariamente indisponível' });
  }
}
