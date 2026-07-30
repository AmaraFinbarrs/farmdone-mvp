import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="flash"
export default class extends Controller {
  // Define both targets
  static targets = [ "notice", "alert" ]

  // Dismiss a single notice message
  dismissNotice(event) {
    const item = event.currentTarget.closest('[data-flash-target="notice"]')
    if (item) item.remove()
  }

  // Dismiss a single alert message
  dismissAlert(event) {
    const item = event.currentTarget.closest('[data-flash-target="alert"]')
    if (item) item.remove()
  }
}
