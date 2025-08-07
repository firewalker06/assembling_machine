module AssemblingMachine
  class YoutubeFeed < Feed
    has_many :videos, class_name: "AssemblingMachine::YoutubeFeedItem", foreign_key: :feed_id, dependent: :destroy
  end
end
