module AssemblingMachine
  class YoutubeFeedItem < FeedItem
    belongs_to :channel, class_name: "AssemblingMachine::YoutubeFeed", foreign_key: :feed_id, inverse_of: :videos
  end
end
