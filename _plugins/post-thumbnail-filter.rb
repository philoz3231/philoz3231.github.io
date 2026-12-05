# frozen_string_literal: true

require "nokogiri"

module PostThumbnailFilter
  # Work from the rendered body so that Markdown, reference-style and HTML
  # images all use the same rule without changing the post itself.
  def first_post_image(content)
    html = content.to_s
    return unless html.match?(/<img\b/i)

    Nokogiri::HTML.fragment(html).css("img[src]").each do |image|
      src = image["src"].strip
      next if src.empty?

      return { "path" => src, "alt" => image["alt"] }
    end

    nil
  end
end

Liquid::Template.register_filter(PostThumbnailFilter)
