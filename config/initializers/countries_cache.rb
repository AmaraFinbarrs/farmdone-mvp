require "benchmark"

print "Initializing global country dictionary... "

execution_time = Benchmark.realtime do
  country_dictionary = {}

  ISO3166::Country.all.each do |c|
    next if c.country_code.blank? || c.alpha2.blank?

    subdivisions_hash = {}

    # CHANGED: Use .subdivisions instead of .states
    c.subdivisions.each do |state_code, state_data|
      next if state_data.name.blank?
      subdivisions_hash[state_code.to_s] = {
        "name" => state_data.name,
        "initials" => state_code.to_s
      }
    end

    country_dictionary[c.alpha2] = {
      "flag"         => c.emoji_flag,
      "name"         => c.common_name,
      "initials"     => c.alpha2,
      "country_code" => c.country_code,
      "states"       => subdivisions_hash # Keeping your key named "states" for your convenience
    }.freeze
  end

  WORLD_COUNTRIES_DICTIONARY = country_dictionary.freeze
end

ms_time = (execution_time * 1000).round(2)

puts "Done! Cached #{WORLD_COUNTRIES_DICTIONARY.size} countries in #{ms_time}ms."
