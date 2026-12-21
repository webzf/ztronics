#!/usr/bin/env ruby
# Validate the Embedded Nerd commerce database without contacting merchants.

require "yaml"
require "date"
require "json"

ROOT = File.expand_path("..", __dir__)
commerce_path = File.join(ROOT, "_data", "commerce.yml")

abort "Missing #{commerce_path}" unless File.file?(commerce_path)

commerce = YAML.load_file(commerce_path) || {}
errors = []
warnings = []
structured_offers = 0
unstructured_enabled_offers = 0

product_ids = Dir[File.join(ROOT, "_products", "*.md")].filter_map do |path|
  text = File.read(path, encoding: "UTF-8")
  next unless text.start_with?("---")
  fm = text.split("---", 3)[1]
  data = YAML.safe_load(fm, permitted_classes: [Date, Time]) || {}
  data["product_id"] || File.basename(path, ".md")
end.to_h { |id| [id, true] }

commerce.each do |product_id, entry|
  unless entry.is_a?(Hash)
    errors << "#{product_id}: entry must be a mapping"
    next
  end

  unless product_ids[product_id]
    errors << "#{product_id}: no matching _products entry"
  end

  stores = entry["stores"]
  unless stores.is_a?(Hash) && !stores.empty?
    errors << "#{product_id}: stores must be a non-empty mapping"
    next
  end

  preferred = entry["preferred_store"].to_s
  unless stores.key?(preferred)
    errors << "#{product_id}: preferred_store '#{preferred}' is not defined"
  end

  preferred_offer = stores[preferred]
  unless preferred_offer.is_a?(Hash) && preferred_offer["enabled"] == true
    errors << "#{product_id}: preferred store '#{preferred}' must be enabled"
  end

  stores.each do |merchant, offer|
    unless offer.is_a?(Hash)
      errors << "#{product_id}/#{merchant}: offer must be a mapping"
      next
    end

    url = offer["affiliate_url"].to_s
    affiliate = offer["affiliate"] != false

    if offer["enabled"] == true
      if offer.key?("product_id")
        structured_offers += 1
      else
        unstructured_enabled_offers += 1
      end

      if affiliate
        errors << "#{product_id}/#{merchant}: enabled affiliate offer needs affiliate_url" if url.empty?
        errors << "#{product_id}/#{merchant}: affiliate_url must be http(s)" unless url.match?(/\Ahttps?:\/\//)
      else
        destination = offer["product_url"].to_s
        errors << "#{product_id}/#{merchant}: enabled non-affiliate offer needs product_url" if destination.empty?
        errors << "#{product_id}/#{merchant}: product_url must be http(s)" unless destination.match?(/\Ahttps?:\/\//)
      end
    end

    if offer.key?("product_id")
      errors << "#{product_id}/#{merchant}: product_id requires product_url" if offer["product_url"].to_s.empty?
      errors << "#{product_id}/#{merchant}: product_url must be http(s)" unless offer["product_url"].to_s.match?(/\Ahttps?:\/\//)
      begin
        Date.iso8601(offer["last_verified"].to_s)
      rescue ArgumentError
        errors << "#{product_id}/#{merchant}: last_verified must be YYYY-MM-DD"
      end
    end
  end
end

# Flag affiliate URLs reused across different products. Reuse can be legitimate,
# but it is often a sign that a generic or wrong destination was copied.
affiliate_usage = Hash.new { |hash, key| hash[key] = [] }
commerce.each do |product_id, entry|
  next unless entry.is_a?(Hash) && entry["stores"].is_a?(Hash)

  entry["stores"].each do |merchant, offer|
    next unless offer.is_a?(Hash)
    next if offer["affiliate"] == false
    url = offer["affiliate_url"].to_s.strip
    next if url.empty?

    affiliate_usage[[merchant, url]] << product_id
  end
end

affiliate_usage.each do |(merchant, url), products|
  next if products.length < 2
  warnings << "#{merchant}: affiliate_url reused by #{products.length} products: #{products.join(", ")}"
end

routes_dir = File.join(ROOT, "go", "hardware")
commerce.each_key do |product_id|
  route = File.join(routes_dir, product_id, "index.html")
  errors << "#{product_id}: missing /go/hardware route" unless File.file?(route)
end

# Validate the interactive selector catalog against the commerce database and routes.
# Catalog IDs may differ from commerce IDs, so use the explicit commerce_id when provided.
catalog_path = File.join(ROOT, "assets", "tools", "esp32-touchscreen-selector", "data", "products.json")
if File.file?(catalog_path)
  begin
    catalog = JSON.parse(File.read(catalog_path, encoding: "UTF-8"))
    selector_products = catalog["products"]
    unless selector_products.is_a?(Array)
      errors << "Selector catalog: products must be an array"
    else
      selector_products.each do |product|
        next unless product.is_a?(Hash)
        catalog_id = product["id"].to_s.strip
        next if catalog_id.empty?
        commerce_id = product["commerce_id"].to_s.strip
        commerce_id = catalog_id if commerce_id.empty?
        errors << "Selector catalog #{catalog_id}: no matching commerce entry '#{commerce_id}'" unless commerce.key?(commerce_id)
        route = File.join(routes_dir, commerce_id, "index.html")
        errors << "Selector catalog #{catalog_id}: missing /go/hardware/#{commerce_id}/ route" unless File.file?(route)
      end
    end
  rescue JSON::ParserError => e
    errors << "Selector catalog: invalid JSON (#{e.message})"
  end
else
  errors << "Missing selector catalog at #{catalog_path}"
end


# Affiliate links in rendered source must carry all required disclosure/security attributes.
# Detect both HTML anchors and Markdown links with kramdown attributes.
affiliate_url_pattern = /(?:[?&]tag=|s\\.click\\.aliexpress\\.com|sensecap_affiliate=|[?&]affiliate(?:_id)?=)/i
required_affiliate_rel = %w[nofollow sponsored noopener]
source_files = Dir.glob(File.join(ROOT, "**", "*.{md,html,liquid}")).reject do |file|
  file.match?(%r{/(?:\\.git|_site|vendor|node_modules)/})
end

source_files.each do |file|
  source = File.read(file, encoding: "UTF-8")
  relative_path = file.delete_prefix("#{ROOT}/")

  # HTML anchors, including multi-line opening tags.
  source.to_enum(:scan, /<a\\b[^>]*>/im).each do
    match = Regexp.last_match
    anchor = match[0]
    anchor_start = match.begin(0)
    href = anchor[/\\bhref\\s*=\\s*["']([^"']+)["']/i, 1]
    next unless href && href.match?(affiliate_url_pattern)

    rel = anchor[/\\brel\\s*=\\s*["']([^"']+)["']/i, 1].to_s.split(/\\s+/)
    missing = required_affiliate_rel - rel
    next if missing.empty?

    line = source[0...anchor_start].count("\\n") + 1
    errors << "#{relative_path}:#{line}: affiliate link missing rel tokens: #{missing.join(", ")}"
  end

  # Markdown links with optional kramdown attribute lists.
  source.to_enum(:scan, /\\[[^\\]]+\\]\\((https?:\\/\\/[^)\\s]+)\\)(?:\\{([^}]*)\\})?/).each do
    match = Regexp.last_match
    url = match[1]
    next unless url.match?(affiliate_url_pattern)

    attributes = match[2].to_s
    rel_value = attributes[/\\brel\\s*=\\s*["']([^"']+)["']/i, 1].to_s
    rel = rel_value.split(/\\s+/)
    missing = required_affiliate_rel - rel
    next if missing.empty?

    line = source[0...match.begin(0)].count("\\n") + 1
    errors << "#{relative_path}:#{line}: affiliate Markdown link missing rel tokens: #{missing.join(", ")}"
  end
end

if errors.any?
  warn "Commerce validation failed:"
  errors.each { |error| warn " - #{error}" }
  exit 1
end

puts "Commerce validation: PASS (#{commerce.length} products)"
puts "Commerce audit: #{structured_offers} structured enabled offers; #{unstructured_enabled_offers} enabled offers without product metadata"
if warnings.any?
  puts "Commerce validation warnings:"
  warnings.each { |warning| puts " - #{warning}" }
end
