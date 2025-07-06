class MakeBookInstanceUserRefsNullable < ActiveRecord::Migration[8.0]
  def change
    change_column_null :book_instances, :lended_by_id,   true
    change_column_null :book_instances, :reserved_by_id, true
  end
end
