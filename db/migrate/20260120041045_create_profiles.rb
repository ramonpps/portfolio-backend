class CreateProfiles < ActiveRecord::Migration[7.1]
  def change
    create_table :profiles do |t|
      # Bio em Português e Inglês
      t.text :bio_pt
      t.text :bio_en

      t.timestamps
    end
  end
end