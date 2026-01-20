class Api::V1::ExperiencesController < ApplicationController
  def index
    experiences = Experience.all.order(start_date: :desc)
    current_locale = params[:locale] || 'pt'

    experiences_json = experiences.map do |exp|
      {
        id: exp.id,
        title: exp.translated_title(current_locale),
        description: exp.translated_description(current_locale),
        company_institution: exp.company_institution,
        start_date: exp.start_date,
        end_date: exp.end_date,
        exp_type: exp.exp_type,
        category: exp.category
      }
    end

    render json: experiences_json
  end
end