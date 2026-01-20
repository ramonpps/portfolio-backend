class CreateExperiences < ActiveRecord::Migration[7.1]
  def change
    create_table :experiences do |t|
      # Campos Base
      t.string :title
      t.string :company_institution
      t.text :description
      t.date :start_date
      t.date :end_date
      t.string :exp_type
      
      # Categoria (Professional vs Personal/Volunteering)
      t.string :category

      # Campos de Tradução (Inglês)
      t.string :title_en
      t.text :description_en

      t.timestamps
    end
  end
end