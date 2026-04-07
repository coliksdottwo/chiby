const nextBtn = document.querySelector('.nxt-btn')
const prevBtb = document.querySelector('.prev-btn')

const uno = document.querySelector('.uno')
const dos = document.querySelector('.dos')
const tres = document.querySelector('.tres')
const quatro = document.querySelector('.quatro')
const singko = document.querySelector('.singko')
const sais = document.querySelector('.sais')
const syete = document.querySelector('.syete')

currentOffer = 1;

nextBtn.addEventListener('click', () => {
  if (currentOffer == 1) {
    clearAll()
    dos.style.display = 'block'

    currentOffer += 1;
    console.log(currentOffer)
  } else if(currentOffer == 2) {
    clearAll()
    tres.style.display = 'block'

    currentOffer += 1;
    console.log(currentOffer)
  }else if(currentOffer == 3) {
    clearAll()
    quatro.style.display = 'block'

    currentOffer += 1;
    console.log(currentOffer)
  }else if(currentOffer == 4) {
    clearAll()
    singko.style.display = 'block'

    currentOffer += 1;
    console.log(currentOffer)
  }else if(currentOffer == 5) {
    clearAll()
    sais.style.display = 'block'

    currentOffer += 1;
    console.log(currentOffer)
  }else if(currentOffer == 6) {
    clearAll()
    syete.style.display = 'block'

    currentOffer += 1;
    console.log(currentOffer)
  }else if(currentOffer == 7) {
    clearAll()
    uno.style.display = 'block'

    currentOffer = 1;
    console.log(currentOffer)
  }

})
prevBtb.addEventListener('click', () => {
  if (currentOffer == 1) {
    clearAll()
    syete.style.display = 'block'

    currentOffer = 7;
    console.log(currentOffer)
  } else if(currentOffer == 2) {
    clearAll()
    uno.style.display = 'block'

    currentOffer -= 1;
    console.log(currentOffer)
  }else if(currentOffer == 3) {
    clearAll()
    dos.style.display = 'block'

    currentOffer -= 1;
    console.log(currentOffer)
  }else if(currentOffer == 4) {
    clearAll()
    tres.style.display = 'block'

    currentOffer -= 1;
    console.log(currentOffer)
  }else if(currentOffer == 5) {
    clearAll()
    quatro.style.display = 'block'

    currentOffer -= 1;
    console.log(currentOffer)
  }else if(currentOffer == 6) {
    clearAll()
    singko.style.display = 'block'

    currentOffer -= 1;
    console.log(currentOffer)
  }else if(currentOffer == 7) {
    clearAll()
    uno.style.display = 'block'

    currentOffer -= 1;
    console.log(currentOffer)
  }
})

function clearAll() {
  uno.style.display = 'none'
  dos.style.display = 'none'
  tres.style.display = 'none'
  quatro.style.display = 'none'
  singko.style.display = 'none'
  sais.style.display = 'none'
  syete.style.display = 'none'
}


const addToCartButtons = document.querySelectorAll('.add-to-cart-btn');
addToCartButtons.forEach((button) => {
  button.addEventListener('click', () => {
    const product_id = button.getAttribute('data-value')
    const order_variant = 'random'
    const order_quantity = 1


    fetch('/add_to_cart', {
      method: 'POST',
      headers: {
        'Content-type': 'application/json',
      },
      body: JSON.stringify(
        {product_id, order_quantity, order_variant},
      ),
    })
    .then(response=>response.json())
    .then(data => {
      if(data.success) {
        addedToCart(button);
        disableButton(button);
        backToNormal(button);
        updateCartQuantity()
        
      } else {
        alert('error')
        
      }
    })

    function updateCartQuantity() {
      fetch('/cart_quantity')
      .then(response=>response.json())
      .then(data=> {
        document.getElementById('cart-quantity-count').innerHTML = data.cart_quantity
      })
    }

  });
});

function addedToCart(button) {
  button.classList.add('added-to-cart');
  button.innerHTML = '<svg width="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"> <path d="M4 12.6111L8.92308 17.5L20 6.5" stroke="white" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path> </g></svg> Added'
}

function disableButton(button) {
  button.disabled = true;
}

function backToNormal(button) {
  setTimeout(() => {
    button.classList.remove('added-to-cart');
    button.innerHTML = 'Add to cart'
    button.disabled = false;
  }, 1500);
}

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








