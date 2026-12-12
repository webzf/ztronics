#!/usr/bin/env ruby
# Verify localized routes and legacy language-root redirects in generated output.
# Polyglot adds the language prefix; localized permalinks must not.
require "rbconfig"

site_root = ARGV.fetch(0) { abort "Usage: ruby scripts/validate-localized-output.rb SITE_ROOT" }
site_root = File.expand_path(site_root)

# The preview build finishes all Polyglot language passes before this validator
# runs. Generate legacy root redirects now so later locale writes cannot erase them.
preview_baseurl = if File.basename(File.dirname(site_root)) == "preview"
  "/preview/#{File.basename(site_root)}"
else
  ""
end
generator = File.join(__dir__, "create-language-root-redirects.rb")
abort "Failed to generate legacy language-root redirects" unless
  system(RbConfig.ruby, generator, site_root, preview_baseurl)

required = %w[
  de/products/guition-jc4827w543/index.html
  es/products/guition-jc4827w543/index.html
  fr/products/guition-jc4827w543/index.html
  de/products/guition-jc8048w550/index.html
  es/products/guition-jc8048w550/index.html
  fr/products/guition-jc8048w550/index.html
  it/products/guition-jc8048w550/index.html
  nl/products/guition-jc8048w550/index.html
  pl/products/guition-jc8048w550/index.html
  pt/products/guition-jc8048w550/index.html
  nl/products/guition-esp32-s3-4848s040/index.html
  de/products/seeed-xiao-esp32s3/index.html
  es/products/seeed-xiao-esp32s3/index.html
  fr/products/seeed-xiao-esp32s3/index.html
  it/products/seeed-xiao-esp32s3/index.html
  nl/products/seeed-xiao-esp32s3/index.html
  pl/products/seeed-xiao-esp32s3/index.html
  pt/products/seeed-xiao-esp32s3/index.html
  nl/products/seeed-xiao-esp32s3-sense/index.html
  nl/products/sunton-esp32-8048s043c/index.html
  nl/sunton-esp32-8048s043c-guide/index.html
  nl/guition-esp32-s3-4848s040-pinout-esphome/index.html
  pl/products/guition-esp32-s3-4848s040/index.html
  pl/products/seeed-xiao-esp32s3-sense/index.html
  pt/products/seeed-xiao-esp32s3-sense/index.html
  pl/products/sunton-esp32-8048s043c/index.html
  pl/sunton-esp32-8048s043c-guide/index.html
  pl/guition-esp32-s3-4848s040-pinout-esphome/index.html
]

errors = []
required.each do |relative_path|
  full_path = File.join(site_root, relative_path)
  if File.file?(full_path)
    puts "Localized route PASS: /#{relative_path.sub(%r{/index\.html$}, "/")}"
  else
    errors << "Missing generated localized page: #{full_path}"
  end
end

%w[de es fr it nl pl pt].each do |language|
  redirect_path = File.join(site_root, language, "index.html")
  if File.file?(redirect_path)
    html = File.read(redirect_path)
    if html.match?(/http-equiv=["']refresh["']/i) && html.include?("location.replace")
      puts "Language-root redirect PASS: /#{language}/"
    else
      errors << "Language-root page is not a redirect: #{redirect_path}"
    end
  else
    errors << "Missing language-root redirect: #{redirect_path}"
  end

  # Polyglot may emit a same-language nested directory for legacy language
  # routes. Only treat it as a duplicate when it contains a generated page;
  # an empty directory or non-page output must not fail the preview build.
  duplicate_root = File.join(site_root, language, language)
  if File.directory?(duplicate_root)
    duplicate_pages = Dir.glob(File.join(duplicate_root, "**", "*.html"))
    errors << "Duplicate language prefix detected: #{duplicate_root}" unless duplicate_pages.empty?
  end
end

# Confirm that the localized Guition pages contain their translated titles,
# not merely that the expected route files exist.
localized_title_checks = {
  "de/products/guition-jc4827w543/index.html" => ["Technische Daten, Pinout", "Specs, Pinout, ESPHome &amp; Price"],
  "es/products/guition-jc4827w543/index.html" => ["especificaciones, pinout", "Specs, Pinout, ESPHome &amp; Price"],
  "fr/products/guition-jc4827w543/index.html" => ["caractéristiques, brochage", "Specs, Pinout, ESPHome &amp; Price"]
}

localized_title_checks.each do |relative_path, (expected_title, english_title)|
  full_path = File.join(site_root, relative_path)
  next unless File.file?(full_path)

  html = File.read(full_path)
  if html.include?(expected_title) && !html.include?(english_title)
    puts "Localized content PASS: /#{relative_path.sub(%r{/index\.html$}, "/")}"
  else
    errors << "Localized content mismatch for #{relative_path}: expected '#{expected_title}' and no English title fallback"
  end
end

if errors.any?
  warn "Localized output validation: FAIL"
  errors.each { |error| warn " - #{error}" }
  exit 1
end

puts "Localized output validation: PASS (#{required.length} localized routes + 7 language-root redirects)"
