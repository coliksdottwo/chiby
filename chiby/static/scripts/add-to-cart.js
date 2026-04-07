let selectedVariant = document.querySelector('.order_variant')
const selectedQuantity = document.querySelector('.quant')

document.querySelectorAll('.optbtn').forEach((btn) => {
  
  btn.addEventListener('click', () => {
    selectedVariant.value = btn.getAttribute('data-value')
    
  })
})



const addToCartButton = document.querySelector('.add-to-cart-btn');

addToCartButton.addEventListener('click', () => {

  const order_quantity = selectedQuantity.value
  const order_variant = selectedVariant.value
  const product_id = addToCartButton.getAttribute('data-value')

  fetch('/add_to_cart', {
    method: 'POST',
    headers: {
      'Content-type': 'application/json'
    },
    body: JSON.stringify(
      {order_quantity, order_variant, product_id}
    )
  })
  .then(response=>response.json())
  .then(data=> {
    if(data.success) {
      addedToCart(addToCartButton);
      disableButton(addToCartButton);
      backToNormal(addToCartButton);
      updateCartQuantity()
    } else {
      alert('Product stocks is not enough!')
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

function addedToCart(button) {
  button.classList.add('added-to-cart');
  button.innerHTML = '<svg width="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg"><g id="SVGRepo_bgCarrier" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-linecap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCarrier"> <path d="M4 12.6111L8.92308 17.5L20 6.5" stroke="white" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"></path> </g></svg> Added'
}

function disableButton(addToCartButton) {
  addToCartButton.disabled = true;
}

function backToNormal(addToCartButton) {
  setTimeout(() => {
    console.log(addToCartButton)
    addToCartButton.classList.remove('added-to-cart');
    addToCartButton.innerHTML = 'Add to cart'
    addToCartButton.disabled = false;
  }, 1500);
}