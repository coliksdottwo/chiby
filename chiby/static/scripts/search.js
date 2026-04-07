const searchValue = document.querySelector('.search-input')
const searchBtn = document.querySelector('.search-btn')

searchBtn.addEventListener('click', () => {

  const searchedValue = searchValue.value
  if (searchValue.value == '') {
    searchValue.style.border = 'solid 1px red'

  } else {
    fetch('/search', {
      method: 'POST',
      headers: {
        'Content-type': 'application/json',

      },
      body: JSON.stringify(
        {searchedValue}
      ),
    })
    .then(response=>response.json())
    .then(data => {
      if(data.success) {
        alert('success')
      }else {
        alert('Error')
      }
    })
  }

})