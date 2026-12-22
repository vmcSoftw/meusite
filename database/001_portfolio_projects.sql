CREATE TABLE IF NOT EXISTS portfolio_projects (
  slug text PRIMARY KEY,
  category text NOT NULL,
  title text NOT NULL,
  description text NOT NULL,
  tags text[] NOT NULL DEFAULT '{}',
  position integer NOT NULL DEFAULT 0,
  published boolean NOT NULL DEFAULT true
);
INSERT INTO portfolio_projects (slug,category,title,description,tags,position)
VALUES
('reserve-labs','Tecnologia educacional','Reserve Labs','Projeto de organização da reserva de laboratórios escolares, com foco em facilitar o planejamento das atividades e o uso dos espaços.',ARRAY['Agendamento','Educação'],1),
('sigred','Sistemas de gestão','SIGRED','Iniciativa de desenvolvimento e aprimoramento de um sistema de gestão de agendas, escalas, eventos e relatórios administrativos.',ARRAY['Gestão','Automação'],2),
('desenvolvimento-de-sistemas','Prática docente','Projetos de Desenvolvimento de Sistemas','Orientação de atividades práticas, estudos de caso e materiais didáticos voltados para programação web, aplicativos e desenvolvimento de software.',ARRAY['Programação','Aprendizagem prática'],3)
ON CONFLICT (slug) DO NOTHING;
