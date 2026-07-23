import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="login-toggle"
export default class extends Controller {
  static targets = [ "emailContainer", "phoneContainer"]

  toggle(event) {
    const selectedType = event.target.value

    // Safely toggles 'hidden' based on the truthy/falsy statement
    this.emailContainerTarget.classList.toggle("hidden", selectedType !== "email")
    this.phoneContainerTarget.classList.toggle("hidden", selectedType !== "mobile_number")
    
  }
}
