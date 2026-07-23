import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="toggle-password-visibility"
export default class extends Controller {
  // Define all the targets we will use
  static targets = ["input", "showIcon", "hideIcon"]

  toggle(){
    // Check if the first input field is empty (no characters typed yet)
    if (this.inputTargets[0].value.trim() === "") {
      // focus the field so the user can start typing
      this.inputTargets[0].focus()
      return
    }

    // Get the password input selector.
    const isPassword =  this.inputTargets[0].type === "password"
    const newType = isPassword ? "text" : "password"

    // Switch all input targets type to text
    this.inputTargets.forEach(input => input.type = newType)


    // Toggle icon visibility classes
    this.showIconTarget.classList.toggle("!hidden", isPassword)
    this.hideIconTarget.classList.toggle("!hidden", !isPassword)
  }
}
