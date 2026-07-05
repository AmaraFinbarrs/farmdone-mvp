import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="login-toggle"
export default class extends Controller {
  static targets = [ "emailContainer", "phoneContainer", "generalContainer" ]

  connect() {
    console.log(" Hello! The login-toggle controller is successfully connected!");
  }

  toggle(event) {
    const selectedType = event.target.value

    // Safely toggles 'hidden' based on the truthy/falsy statement
    this.emailContainerTarget.classList.toggle("hidden", selectedType !== "email")
    this.phoneContainerTarget.classList.toggle("hidden", selectedType !== "phone_number")
    
    // This will ALWAYS stay hidden in both scenarios based on your current logic
    this.generalContainerTarget.classList.add("hidden")
  }
}
