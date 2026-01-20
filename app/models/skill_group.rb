class SkillGroup < ApplicationRecord
  # Método para traduzir o título
  def translated_title(locale)
    (locale.to_s == 'en' && title_en.present?) ? title_en : title_pt
  end

  # Converte a string de skills em Array para o JSON
  def skill_list
    skills.split(',').map(&:strip)
  end
end