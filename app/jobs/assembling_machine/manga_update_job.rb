module AssemblingMachine
  class MangaUpdateJob < ApplicationJob
    queue_as :feed_tracker

    def perform
      chapters = []
      AssemblingMachine::MangaFeed.all.each do |manga|
        request = Faraday.get(manga.source)
        feed = Nokogiri::XML(request.body)
        feed.xpath("//item").first.tap do |item|
          title = item.at_xpath("title").text
          description = item.at_xpath("description").text

          if manga.chapters.find_by(title: title).blank?
            chapters << manga.chapters.create(title: title, content: description, link: manga.reader_url)
          end
        end
      end

      http_client = Faraday.new(url: ENV.fetch("MANGA_TRACKER_DISCORD_WEBHOOK_URL")) do |faraday|
                      faraday.response :logger
                    end
      if chapters.present?
        http_client.post do |request|
          request.headers = { "Content-Type": "application/json" }
          request.body = {
            embeds: embeds_from_chapters(chapters)
          }.to_json
        end
      end
    end

    private

      def embeds_from_chapters(chapters)
        chapters.map do |chapter|
          {
            type: "rich",
            url: chapter.link,
            title: "#{chapter.title} - #{chapter.content}",
            color: 1752220
          }
        end
      end
  end
end
