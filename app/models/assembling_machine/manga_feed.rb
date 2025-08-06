module AssemblingMachine
  class MangaFeed < Feed
    has_many :chapters, class_name: "AssemblingMachine::MangaItem", foreign_key: :feed_id, dependent: :destroy
  end
end
