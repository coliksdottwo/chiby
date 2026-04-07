const showLogout = document.querySelector('.logout-btn')
const logoutContainer = document.querySelector('.logout-container')

showLogout.addEventListener('click', () => {
  logoutContainer.style.display = 'flex'
})

const noOpt = document.querySelector('.no')

noOpt.addEventListener('click', () => {
  logoutContainer.style.display = 'none'
})