const voucherFormContainer = document.querySelector('.add-voucher-container')
const openVoucher = document.querySelector('.add-voucher-opener')
const closeAddCoucher = document.querySelector('.close-voucher')


openVoucher.addEventListener('click', () => {
  voucherFormContainer.style.display = 'flex'
})

closeAddCoucher.addEventListener('click', () => {
  voucherFormContainer.style.display = 'none'
})