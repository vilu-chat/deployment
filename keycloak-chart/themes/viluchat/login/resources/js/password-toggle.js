for (const toggle of document.querySelectorAll('[data-toggles]')) {
  const passwordInput = document.getElementById(toggle.dataset.toggles)

  toggle.addEventListener('click', () => {
    const reveal = passwordInput.type === 'password'
    passwordInput.type = reveal ? 'text' : 'password'
    toggle.setAttribute('aria-pressed', String(reveal))
  })
}
