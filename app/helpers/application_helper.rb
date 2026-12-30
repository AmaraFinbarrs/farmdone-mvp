module ApplicationHelper
  # 1. Dedicated Country Name Dropdown (e.g., "🇳🇬 Nigeria" -> "NG")
  def country_options_for_select
    WORLD_COUNTRIES_DICTIONARY.map do |key, data|
      [ "#{data['name']} #{data['flag']}", data["initials"] ]
    end.sort_by { |label, _value| label }
  end

  # 2. Dedicated Phone Prefix Dropdown (e.g., "+234 (Nigeria)" -> "234")
  def country_code_options_for_select
    WORLD_COUNTRIES_DICTIONARY.map do |key, data|
      label = "#{data['name']} (+#{data['country_code']}) #{data['flag']}"

      [ label, data["country_code"] ]
    end.sort_by { |label, _value| label }
  end

  # 3. Dedicated State Dropdown based on a chosen country initials code
  def state_options_for_select(country_initials)
    country_data = WORLD_COUNTRIES_DICTIONARY[country_initials.to_s.upcase]
    return [] unless country_data && country_data["states"]

    country_data["states"].map do |key, state|
      [ state["name"], state["initials"] ]
    end.sort_by { |name, _value| name }
  end

  def hide_app_wide_flash_message?
    return true if controller_name.in?(%w[sessions confirmations passwords unlocks])
    return true if controller_name == "registrations" && action_name == "new"
    return true if controller_name == "pages" && action_name == "app"

    false
  end
end
