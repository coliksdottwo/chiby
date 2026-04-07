const editOpener = document.querySelectorAll('.edit-product-opener')
const editContainer = document.querySelector('.edit-product-container')
const closeEdit = document.querySelector('.close-edit')

editOpener.forEach((button) => {
  button.addEventListener('click', () => {
      editContainer.style.display = 'flex';
      const row = button.closest('tr');

      const productImage = row.querySelector('td:nth-child(1) img').src;
      const productId = row.querySelector('td:nth-child(2)').innerText;
      const productName = row.querySelector('td:nth-child(3)').innerText;
      const productPrice = row.querySelector('td:nth-child(4)').innerText;
      const productStocks = row.querySelector('td:nth-child(5)').innerText;

      console.log(productImage, productId, productName, productPrice, productStocks)

      document.querySelector('.prod-img').src = productImage
      document.querySelector('.prod-name').value = productName
      document.querySelector('.prod-stocks').value = productStocks
      document.querySelector('.prod-price').value = productPrice
      document.querySelector('.prod-id').value = productId
  });
});

closeEdit.addEventListener('click', () => {
  editContainer.style.display = 'none'
})

const addProdContainer = document.querySelector('.add-product-container')
const addProductOpener = document.querySelector('.add-product-opener')
const closer = document.querySelector('.close-add-product')

addProductOpener.addEventListener('click', () => {
  addProdContainer.style.display = 'flex'
})

closer.addEventListener('click', () => {
  addProdContainer.style.display = 'none'
})

