const passwordInput = document.getElementById('password')
const passwordToggle = document.getElementById('password-toggle')

passwordToggle.addEventListener('click', () => {
  const reveal = passwordInput.type === 'password'
  passwordInput.type = reveal ? 'text' : 'password'
  passwordToggle.setAttribute('aria-pressed', String(reveal))
})
