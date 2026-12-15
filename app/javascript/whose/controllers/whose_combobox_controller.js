import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "list", "option"]

  connect() {
    this.close()
  }

  toggle() {
    this.listTarget.hidden ? this.open() : this.close()
  }

  filter() {
    const matches = this.matches
    matches.length === 0 || this.isFullName ? this.close() : this.show(matches)
  }

  open() {
    const matches = this.matches
    this.show(matches.length === 0 || this.isFullName ? this.optionTargets : matches)
  }

  close() {
    this.mark(null)
    this.listTarget.hidden = true
    this.inputTarget.setAttribute("aria-expanded", "false")
  }

  navigate(event) {
    if (event.key === "Escape") this.close()
    if (event.key === "Enter" && this.marked) {
      event.preventDefault()
      this.choose(this.marked)
    }
    if (event.key === "ArrowDown" || event.key === "ArrowUp") {
      event.preventDefault()
      if (this.listTarget.hidden) this.open()
      this.markNext(event.key === "ArrowDown" ? 1 : -1)
    }
  }

  keepFocus(event) {
    event.preventDefault()
  }

  pick(event) {
    const option = event.target.closest("[role=option]")
    if (option) this.choose(option)
  }

  choose(option) {
    this.inputTarget.value = option.textContent.trim()
    this.inputTarget.dispatchEvent(new Event("input", { bubbles: true }))
  }

  show(options) {
    this.mark(null)
    this.optionTargets.forEach((option) => (option.hidden = !options.includes(option)))
    this.listTarget.hidden = false
    this.inputTarget.setAttribute("aria-expanded", "true")
  }

  markNext(step) {
    const options = this.optionTargets.filter((option) => !option.hidden)
    const index = this.marked ? options.indexOf(this.marked) + step : step > 0 ? 0 : -1
    this.mark(options.at(index % options.length))
  }

  mark(option) {
    this.marked?.setAttribute("aria-selected", "false")
    this.marked = option
    if (!option) return this.inputTarget.removeAttribute("aria-activedescendant")

    option.setAttribute("aria-selected", "true")
    option.scrollIntoView({ block: "nearest" })
    this.inputTarget.setAttribute("aria-activedescendant", option.id)
  }

  get typed() {
    return this.inputTarget.value.trim().toLowerCase()
  }

  get matches() {
    return this.optionTargets.filter((option) => option.dataset.words.includes(this.typed))
  }

  get isFullName() {
    return this.optionTargets.some((option) => option.textContent.trim().toLowerCase() === this.typed)
  }
}
