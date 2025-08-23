module AssemblingMachine
  class YoutubeUpdateJob < ApplicationJob
    TYPEFULLY_API_URL = "https://api.typefully.com/v1/drafts/"

    queue_as :feed_tracker

    def perform
      videos = []
      AssemblingMachine::YoutubeFeed.all.each do |youtube|
        request = Faraday.get(youtube.source)
        feed = Nokogiri::XML(request.body)
        feed.remove_namespaces! # Remove namespaces to simplify XPath queries

        feed.xpath("//entry").first.tap do |item|
          title = item.at_xpath("group/title").text
          description = item.at_xpath("group/description").text
          link = item.at_xpath("link/@href").value

          if youtube.videos.find_by(title: title).blank?
            videos << youtube.videos.create(title: title, content: description, link: link)
          end
        end
      end

      typefully_api = Faraday.new(url: TYPEFULLY_API_URL) do |faraday|
                      faraday.request :json
                      faraday.response :logger, Logger.new(STDOUT), bodies: true # 👈 enables body logging
                      faraday.adapter Faraday.default_adapter
                    end

      discord_webhook = Faraday.new(url: ENV.fetch("YOUTUBE_TRACKER_DISCORD_WEBHOOK_URL")) do |faraday|
                        faraday.request :json
                        faraday.response :logger, Logger.new(STDOUT), bodies: true # 👈 enables body logging
                        faraday.adapter Faraday.default_adapter
                      end

      if videos.present?
        videos.each do |video|
          typefully_api.post do |request|
            request.headers = {
              "Content-Type": "application/json",
              "X-API-KEY": "Bearer #{ENV.fetch("TYPEFULLY_API_KEY")}"
            }
            request.body = {
              content: content_for_typefully(video),
              threadify: true
            }
          end

          discord_webhook.post do |request|
            request.headers = { "Content-Type": "application/json" }
            request.body = {
              content: "<@&#{ENV.fetch("YOUTUBE_TRACKER_DISCORD_ROLE_ID")}>\n#{video.link}"
            }.to_json
          end
        end
      end
    end

    private

    def content_for_typefully(video)
      <<~TEXT
        #{video.title}




        #{video.link}




        #{video.content}
      TEXT
    end
  end
end
