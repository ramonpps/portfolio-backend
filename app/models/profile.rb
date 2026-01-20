class Profile < ApplicationRecord
  # Garante que sempre retorne o primeiro perfil ou crie um padrão
  def self.instance
    first_or_create!(
      bio_pt: "Texto padrão em português...",
      bio_en: "Default text in English..."
    )
  end

  # Lógica de Tradução
  def translated_bio(locale)
    (locale.to_s == 'en' && bio_en.present?) ? bio_en : bio_pt
  end
end