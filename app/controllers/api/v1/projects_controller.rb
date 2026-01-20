class Api::V1::ProjectsController < ApplicationController
  def index
    # Pega os projetos ordenados
    projects = Project.all.order(created_at: :desc)
    
    # Detecta o idioma (padrão é 'pt')
    current_locale = params[:locale] || 'pt'

    # Monta o JSON final processado
    projects_json = projects.map do |project|
      {
        id: project.id,
        title: project.translated_title(current_locale), # Usa a lógica do Model
        description: project.translated_description(current_locale), # Usa a lógica do Model
        stack: project.stack,
        category: project.category,
        github_url: project.github_url,
        live_url: project.live_url,
        created_at: project.created_at
      }
    end

    render json: projects_json
  end
end