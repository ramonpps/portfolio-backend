class Experience < ApplicationRecord
  # Define o Enum
  enum :category, { professional: 'professional', personal: 'personal' }

  # Validações
  validates :category, presence: true
  validates :title, presence: true

  # Métodos auxiliares para o Frontend pegar o texto certo
  def translated_title(locale)
    (locale.to_s == 'en' && title_en.present?) ? title_en : title
  end

  def translated_description(locale)
    (locale.to_s == 'en' && description_en.present?) ? description_en : description
  end
end