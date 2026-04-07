const archiveOpener = document.querySelector('.archive-opener')
const archiveCloser = document.querySelector('.archive-closer')
const archiveContainer = document.querySelector('.archive-container')

archiveOpener.addEventListener('click', () => {
  archiveContainer.style.display = 'flex'
})

archiveCloser.addEventListener('click', () => {
  archiveContainer.style.display = 'none'
})

///
const id_opener = document.querySelectorAll('.image-zoom')
const id_container = document.querySelector('.valid_id-container')
const close_id = document.querySelector('.close-img')


id_opener.forEach((btn) => {
  btn.addEventListener('click', () => {
    const valid_id = btn.getAttribute("data-seller-img")

    document.querySelector('.valid-image').innerHTML=`<img src="/${valid_id}" class="valid-img">`

    id_container.style.display='flex'

  })
})

close_id.addEventListener('click', () => {
  id_container.style.display='none'
})

