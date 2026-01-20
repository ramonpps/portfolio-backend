class CreateProjects < ActiveRecord::Migration[7.1]
  def change
    create_table :projects do |t|
      # Campos Base
      t.string :title
      t.text :description
      t.string :stack
      t.string :github_url
      t.string :live_url
      
      # Categoria (Academic vs Personal)
      t.string :category

      # Campos de Tradução (Inglês)
      t.string :title_en
      t.text :description_en

      t.timestamps
    end
  end
end