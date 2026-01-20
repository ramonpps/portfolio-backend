puts "🌱 Atualizando Ecossistema (Ordem e Dados)..."

# Limpa tudo para garantir que não haja duplicatas ou lixo
Project.destroy_all
Experience.destroy_all
Profile.destroy_all
SkillGroup.destroy_all

# ==============================================================================
# 1. PERFIL PROFISSIONAL
# ==============================================================================
Profile.create!(
  bio_pt: "Desenvolvedor de Software Full Stack com sólida base acadêmica em Ciência da Computação pela UFF. Minha atuação foca na construção de ecossistemas digitais robustos, integrando backends escaláveis (Ruby on Rails, Node.js, Spring) a interfaces reativas e modernas (React, Flutter). \n\nTenho experiência prática na arquitetura de bancos de dados relacionais e não-relacionais (MySQL, Postgres, Firebase) e na orquestração de ambientes com Docker. Combinando rigor técnico com metodologias ágeis (Scrum/Kanban) e fluência em inglês, transformo requisitos complexos em soluções de software de alto valor agregado.",
  bio_en: "Full Stack Software Developer with a solid academic background in Computer Science at UFF. My focus is on building robust digital ecosystems, integrating scalable backends (Ruby on Rails, Node.js, Spring) with modern reactive interfaces (React, Flutter). \n\nI have practical experience in architecting relational and non-relational databases (MySQL, Postgres, Firebase) and orchestrating environments with Docker. Combining technical rigor with agile methodologies (Scrum/Kanban) and fluency in English, I transform complex requirements into high-value software solutions."
)

# ==============================================================================
# 2. SKILL GROUPS (ORDEM CORRIGIDA)
# ==============================================================================
SkillGroup.create!([
  {
    title_pt: "Core Full Stack",
    title_en: "Core Full Stack",
    icon_name: "Layers",
    skills: "Ruby on Rails, React.js, Flutter (Dart), Spring Boot (Java), Flask (Python), Node.js, TypeScript",
    display_order: 1 # <--- AGORA É O PRIMEIRO
  },
  {
    title_pt: "Databases",
    title_en: "Databases",
    icon_name: "Database",
    skills: "MySQL, PostgreSQL, Firebase, InfluxDB",
    display_order: 2 # <--- AGORA É O SEGUNDO (EMBAIXO/DEPOIS DO CORE)
  },
  {
    title_pt: "DevOps & Tools",
    title_en: "DevOps & Tools",
    icon_name: "Workflow",
    skills: "Docker, API RESTful, Graph API, Git/GitHub, TDD / Capybara, Linux, Scrum / Kanban",
    display_order: 3
  }
])

# ==============================================================================
# 3. PROJETOS
# ==============================================================================
Project.create!([
  {
    title: "Sistema de Visão para Catamarã Autônomo",
    title_en: "Autonomous Catamaran Vision System",
    description: "Sistema de processamento de vídeo em tempo real para coleta de dados de navegação e água. Otimização crítica de banda de rede.",
    description_en: "Real-time video processing system for navigation and water data collection. Critical network bandwidth optimization.",
    stack: "Python, ReactJs, Network Protocols",
    category: "personal",
    github_url: "https://github.com/ramonpps",
    created_at: Time.now
  },
  {
    title: "Prontuário Eletrônico Dinâmico",
    title_en: "Dynamic Electronic Health Record",
    description: "Aplicação Full Stack para gestão médica complexa. Integração robusta entre React (Frontend) e Rails (Backend).",
    description_en: "Full Stack application for complex medical management. Robust integration between React (Frontend) and Rails (Backend).",
    stack: "Ruby on Rails, React.js, MySQL",
    category: "personal",
    github_url: "https://github.com/ramonpps",
    created_at: Time.now - 1.month
  },
  {
    title: "Plataforma de Gestão Acadêmica",
    title_en: "Academic Management Platform",
    description: "Módulo de pós-graduação focado em integridade de dados acadêmicos, desenvolvido com práticas de Test Driven Development (TDD).",
    description_en: "Postgraduate module focused on academic data integrity, developed with Test Driven Development (TDD) practices.",
    stack: "Ruby on Rails, Bootstrap, Capybara, MySQL",
    category: "academic",
    github_url: "https://github.com/ramonpps",
    created_at: Time.now - 6.months
  },
  {
    title: "Portal de Adoção de Animais",
    title_en: "Animal Adoption Portal",
    description: "Aplicação web focada em UX/UI e acessibilidade para conectar abrigos a adotantes. Primeiro contato com fluxo profissional de Git.",
    description_en: "Web application focused on UX/UI and accessibility to connect shelters with adopters. First contact with professional Git flow.",
    stack: "HTML5, CSS3, JavaScript, WordPress",
    category: "academic",
    github_url: "https://github.com/ramonpps",
    created_at: Time.now - 1.year
  }
])

# ==============================================================================
# 4. EXPERIÊNCIAS
# ==============================================================================
Experience.create!([
  {
    title: "Desenvolvedor Mobile & Web",
    title_en: "Mobile & Web Developer",
    company_institution: "AAR Educação Gestão e Inovação em Saúde",
    description: "Desenvolvimento de aplicação mobile educacional médica em parceria com a UNIMED (Flutter/Firebase) e uma aplicação web de prontuário eletrônico (React.js/Ruby on Rails). Foco em lógicas complexas de exibição e resgate de dados.",
    description_en: "Development of a medical educational mobile application in partnership with UNIMED (Flutter/Firebase) and an Electronic Health Record web application (React.js/Ruby on Rails). Focus on complex logic for data display and retrieval.",
    start_date: "2024-11-01",
    end_date: nil,
    category: "professional",
    exp_type: "professional"
  },
  {
    title: "Desenvolvedor de Software",
    title_en: "Software Developer",
    company_institution: "Universidade Federal Fluminense",
    description: "Manutenção dos sistemas da universidade. Desenvolvimento da plataforma de pós-graduação (lançamento de notas, avisos, diplomas). Uso de TDD com Capybara.",
    description_en: "Maintenance of university systems. Development of the postgraduate platform (grade entry, notices, diplomas). Usage of TDD with Capybara.",
    start_date: "2023-08-01",
    end_date: "2024-04-01",
    category: "professional",
    exp_type: "professional"
  },
  {
    title: "Desenvolvedor de Software",
    title_en: "Software Developer",
    company_institution: "Innomaker Brasil",
    description: "Desenvolvimento de sistema para catamarã autônomo. Criação de servidor Python para processamento de vídeo e interface ReactJs. Otimização de transferência de dados em 90%.",
    description_en: "Development of a system for an autonomous catamaran. Creation of a Python server for video processing and a ReactJs interface. Data transfer optimization by 90%.",
    start_date: "2022-11-01",
    end_date: "2023-10-01",
    category: "professional",
    exp_type: "professional"
  },
  {
    title: "Trainee em Desenvolvimento",
    title_en: "Development Trainee",
    company_institution: "IN Junior",
    description: "Desenvolvimento de aplicação web para adoção de animais. Entregas técnicas utilizando CMS e tecnologias web básicas.",
    description_en: "Development of a web application for animal adoption. Technical deliverables using CMS and basic web technologies.",
    start_date: "2022-07-01",
    end_date: "2022-08-01",
    category: "professional",
    exp_type: "professional"
  }
])

puts "✅ Banco de dados atualizado! Rode 'rails db:seed' para aplicar."