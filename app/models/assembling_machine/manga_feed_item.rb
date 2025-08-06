module AssemblingMachine
  class MangaFeedItem < FeedItem
    belongs_to :manga, class_name: "AssemblingMachine::MangaFeed", foreign_key: :feed_id, inverse_of: :chapters
  end
end
