// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

const disableExistingSubmitButtons = () => {
  const formButtons = document.querySelectorAll("[type=submit]")

  for (let i = 0; i < formButtons.length; i++) {
    formButtons[i].setAttribute("disabled", true)
  }
}

// Used by Rails controller turbo-stream actions when then need to replicate traditional HTTP redirects
Turbo.StreamActions.perform_redirect = function () {
  disableExistingSubmitButtons()
  Turbo.visit(this.target)
}
