import { Controller } from "@hotwired/stimulus" 

export default class extends Controller {
  static targets = ["countdown"]
  static values = { expiresAt: String, loginUrl: String }

  connect() {
    if (!this.hasExpiresAtValue) return

    this.expirationTime = new Date(this.expiresAtValue).getTime()
    this.updateTimer()
    this.timer = setInterval(() => this.updateTimer(), 1000)
  }

  disconnect() {
    if (this.timer) clearInterval(this.timer)
  }

  updateTimer() {
    const now = new Date().getTime()
    const distance = this.expirationTime - now

    if (distance <= 0) {
      clearInterval(this.timer)
      this.countdownTarget.textContent = "00:00"

      // Auto-redirect to the sign-in page when timer expires
      if (this.hasLoginUrlValue) {
        Turbo.visit(this.loginUrlValue)
      }
      
      return
    }

    const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60))
    const seconds = Math.floor((distance % (1000 * 60)) / 1000)

    const formattedMinutes = String(minutes).padStart(2, '0')
    const formattedSeconds = String(seconds).padStart(2, '0')

    this.countdownTarget.textContent = `${formattedMinutes}:${formattedSeconds}`
  }
}