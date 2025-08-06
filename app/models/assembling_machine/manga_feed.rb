module AssemblingMachine
  class MangaFeed < Feed
    has_many :chapters, class_name: "AssemblingMachine::MangaItem", foreign_key: :feed_id, dependent: :destroy

    store_accessor :options, :reader_url
  end
end
