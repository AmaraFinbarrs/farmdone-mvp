import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["countdown", "resendContainer"]
  static values = { expiresAt: String }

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
      this.resendContainerTarget.classList.remove("d-none") // Show resend UI when expired
      return
    }

    const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60))
    const seconds = Math.floor((distance % (1000 * 60)) / 1000)

    const formattedMinutes = String(minutes).padStart(2, '0')
    const formattedSeconds = String(seconds).padStart(2, '0')

    this.countdownTarget.textContent = `${formattedMinutes}:${formattedSeconds}`
  }
}