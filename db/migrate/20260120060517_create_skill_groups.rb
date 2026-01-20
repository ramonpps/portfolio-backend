class CreateSkillGroups < ActiveRecord::Migration[7.1]
  def change
    create_table :skill_groups do |t|
      t.string :title_pt
      t.string :title_en
      t.string :icon_name      # Para mapear o ícone no front (ex: 'database')
      t.text :skills           # Vamos salvar como string separada por vírgula ou JSON
      t.integer :display_order # Para controlar a ordem de exibição

      t.timestamps
    end
  end
end