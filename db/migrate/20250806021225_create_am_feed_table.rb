class CreateAmFeedTable < ActiveRecord::Migration[8.0]
  def change
    create_table :am_feeds do |t|
      t.string :title, null: false
      t.string :source, null: false
      t.string :tag, null: false
      t.text :options

      t.timestamps
    end

    create_table :am_feed_items do |t|
      t.references :feed, null: false, foreign_key: { to_table: :am_feeds }
      t.string :title, null: false
      t.string :link, null: false
      t.text :content, null: false
      t.text :options

      t.timestamps
    end
  end
end
