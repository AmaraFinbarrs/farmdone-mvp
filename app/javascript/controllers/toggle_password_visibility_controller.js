import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="toggle-password-visibility"
export default class extends Controller {
  static targets = ["input", "showIcon", "hideIcon", "button"]

  connect() {
    this.toggleButtonVisibility()
  }

  // Check all inputs: show button if ANY input field has typed text
  toggleButtonVisibility() {
    if (!this.hasInputTarget) return

    const hasValue = this.inputTargets.some(input => input.value.trim().length > 0)

    if (this.hasButtonTarget) {
      this.buttonTarget.classList.toggle("hidden", !hasValue)
    }
  }

  toggle() {
    if (!this.hasInputTarget) return

    // Determine state from the first input field
    const isPassword = this.inputTargets[0].type === "password"
    const newType = isPassword ? "text" : "password"

    // Toggle type for ALL inputs within this controller scope (Password & Confirmation)
    this.inputTargets.forEach(input => input.type = newType)

    // Toggle icon visibility classes
    if (this.hasShowIconTarget && this.hasHideIconTarget) {
      this.showIconTarget.classList.toggle("!hidden", isPassword)
      this.hideIconTarget.classList.toggle("!hidden", !isPassword)
    }
  }
}