const resImg = document.querySelectorAll('.res-img')
const mainImg = document.querySelector('.item-img')

resImg.forEach((image) => {
  image.addEventListener('mouseover', () => {
    mainImg.src = image.src
  })
})

const pfpOptions = document.querySelector('.options-container')

document.getElementById('show-pfp-option').addEventListener('mouseover', () => {
  pfpOptions.style.display = 'flex'
})

document.getElementById('show-pfp-option').addEventListener('mouseout', () => {
  pfpOptions.style.display = 'none'
})

pfpOptions.addEventListener('mouseover', () => {
  pfpOptions.style.display = 'flex'
})
pfpOptions.addEventListener('mouseout', () => {
  pfpOptions.style.display = 'none'
})

document.querySelector('.open-logout').addEventListener('click', () => {
  document.querySelector('.logout-confirmation').style.display = 'flex'
})

const noBtn = document.querySelector('.no-btn')

noBtn.addEventListener('click', () => {
  document.querySelector('.logout-confirmation').style.display = 'none'
})