module ApplicationHelper
  def world_countries_pills
    # Loads instantly from local machine memory
    ISO3166::Country.all.map do |country|
      # Generates: ["🇳🇬 Nigeria", "NG"]
      [ "#{country.emoji_flag} #{country.common_name}", country.alpha2 ]
    end.sort_by { |label, _code| label }
  end
end
