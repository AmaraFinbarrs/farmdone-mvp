// country_states_controller
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["countrySelect", "stateSelect"]

  updateStates(event) {
    const countryCode = event.target.value

    // If they unselected the country, reset the state dropdown
    if (!countryCode) {
      this.stateSelectTarget.innerHTML = '<option value="">Select State</option>'
      return
    }

    // Fetch the cached states JSON from our Rails route
    fetch(`/countries/${countryCode}/states.json`)
      .then(response => response.json())
      .then(states => {
        // Clear old options and add the placeholder prompt back
        this.stateSelectTarget.innerHTML = '<option value="">Select State</option>'
        
        // Loop through the states array pairs and append them as options
        states.forEach(([name, initials]) => {
          const option = new Option(name, initials)
          this.stateSelectTarget.add(option)
        })
      })
  }
}