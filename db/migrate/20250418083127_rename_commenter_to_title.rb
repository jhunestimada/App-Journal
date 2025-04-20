class RenameCommenterToTitle < ActiveRecord::Migration[7.2]
  def change
    rename_column :tasks, :commenter, :title
  end
end
