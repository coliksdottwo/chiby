const allContainer = document.querySelector('.all-container');
const shipContainer = document.querySelector('.ship-container');
const receiveContainer = document.querySelector('.receive-container');
const completedContainer = document.querySelector('.completed-container');
const to_payContainer = document.querySelector('.to-pay-container');
const cancelledContainer = document.querySelector('.cancelled-container');


const changePassContainer = document.querySelector('.change-password-container')
const changePassBtn = document.querySelector('.show-change-pass-cont')
const closeChange = document.querySelector('.clsoe-change-pass')


const allBtn = document.querySelector('.all');
const shipBtn = document.querySelector('.ship');
const receiveBtn = document.querySelector('.receivet');
const completedBtn = document.querySelector('.comp');
const topayBtn = document.querySelector('.to-pay')
const canBtn = document.querySelector('.canas')


changePassBtn.addEventListener('click', () => {
  changePassContainer.style.display = 'flex'
})

closeChange.addEventListener('click', () => {
  changePassContainer.style.display = 'none'
})


function RemoveActive() {
  allBtn.classList.remove('active')
  shipBtn.classList.remove('active')
  receiveBtn.classList.remove('active')
  completedBtn.classList.remove('active')
  topayBtn.classList.remove('active')
  canBtn.classList.remove('active')

}

function ChageContent() {
  allContainer.style.display = 'none';
  shipContainer.style.display = 'none';
  receiveContainer.style.display = 'none';
  completedContainer.style.display = 'none';
  to_payContainer.style.display = 'none';
  changePassContainer.style.display = 'none';
  cancelledContainer.style.display = 'none';
}

canBtn.addEventListener('click', () => {
  if(!canBtn.classList.contains('active')) {
    RemoveActive();
    canBtn.classList.add('active');

    ChageContent();
    cancelledContainer.style.display = 'block';
  }
})


allBtn.addEventListener('click', () => {
  if(!allBtn.classList.contains('active')) {
    RemoveActive();
    allBtn.classList.add('active');

    ChageContent();
    allContainer.style.display = 'block';
  }
})

shipBtn.addEventListener('click', () => {
  if(!shipBtn.classList.contains('active')) {
    RemoveActive();
    shipBtn.classList.add('active');

    ChageContent();
    shipContainer.style.display = 'block';
  }
})

receiveBtn.addEventListener('click', () => {
  if(!receiveBtn.classList.contains('active')) {
    RemoveActive();
    receiveBtn.classList.add('active');

    ChageContent();
    receiveContainer.style.display = 'block';
  }
})

completedBtn.addEventListener('click', () => {
  if(!completedBtn.classList.contains('active')) {
    RemoveActive();
    completedBtn.classList.add('active');

    ChageContent();
    completedContainer.style.display = 'block';
  }
})
topayBtn.addEventListener('click', () => {
  if(!topayBtn.classList.contains('active')) {
    RemoveActive();
    topayBtn.classList.add('active');

    ChageContent();
    to_payContainer.style.display = 'block';
  }
})


const profileBtn = document.querySelector('.profile-btn')
const purchaseBtn = document.querySelector('.purchases-btn')
const addressesBtn = document.querySelector('.addresses-btn')
const securityBtn = document.querySelector('.security-btn')


const profileContainer = document.querySelector('.info-container')
const purchasesContainer = document.querySelector('.my-purchases-container')
const addressesContainer = document.querySelector('.my-addresses-container')
const accountContainer = document.querySelector('.account-security-container')

function removeActiveNig() {
  profileBtn.classList.remove('active-nig')
  purchaseBtn.classList.remove('active-nig')
  addressesBtn.classList.remove('active-nig')
  securityBtn.classList.remove('active-nig')
}

function changeContents() {
  profileContainer.style.display = 'none'
  purchasesContainer.style.display = 'none'
  addressesContainer.style.display = 'none'
  accountContainer.style.display = 'none'
  changePassContainer.style.display = 'none';
}



profileBtn.addEventListener('click', () => {
  if(!profileBtn.classList.contains('active-nig')) {
    removeActiveNig();
    profileBtn.classList.add('active-nig')

    changeContents();
    profileContainer.style.display = 'block'
  }
})

purchaseBtn.addEventListener('click', () => {
  if(!purchaseBtn.classList.contains('active-nig')) {
    removeActiveNig();
    purchaseBtn.classList.add('active-nig')

    changeContents();
    purchasesContainer.style.display = 'block'
  }
})

addressesBtn.addEventListener('click', () => {
  if(!addressesBtn.classList.contains('active-nig')) {
    removeActiveNig();
    addressesBtn.classList.add('active-nig')

    changeContents();
    addressesContainer.style.display = 'block'
  }
})

securityBtn.addEventListener('click', () => {
  if(!securityBtn.classList.contains('active-nig')) {
    removeActiveNig();
    securityBtn.classList.add('active-nig')

    changeContents();
    accountContainer.style.display = 'block'
  }
  
})


let rating = 0;

  function openRating() {
    document.getElementById("ratingModal").style.display = "block";
  }

  function closeRating() {
    document.getElementById("ratingModal").style.display = "none";
  }

  function setRating(value) {
    rating = value;
    const stars = document.querySelectorAll(".star");
    stars.forEach((star, index) => {
      star.style.color = index < value ? "yellow" : "black";
    });
  }

  let currentProductId = null;
  let currentRating = 0;
  let buyerId = 456; 

  
  const ratebtn = document.querySelectorAll('.openrate')
  ratebtn.forEach((button) => {
    button.addEventListener('click', () => {
      currentProductId = button.getAttribute("data-value");
      currentOrderId = button.getAttribute('data-order-id')
      document.getElementById("ratingModal").style.display = "block";
      document.querySelector('.rate_product_id').value = currentProductId
      console.log(currentProductId)
      document.querySelector('.order_id').value = currentOrderId
    })
  }) 
  
  function closeRating() {
      document.getElementById("ratingModal").style.display = "none";
  }

  function setRating(starValue) {
      const ratingInput = document.querySelector('.rating-input')
      ratingInput.value = starValue

      currentRating = starValue;
      const stars = document.querySelectorAll('.star');
      stars.forEach(star => {
          if (parseInt(star.getAttribute('data-value')) <= starValue) {
              star.style.color = "yellow"; 
          } else {
              star.style.color = "gray"; 
          }

      });
  }
  
  function submitRating() {
      if (currentRating === 0) {
          alert("Please select a rating before submitting!");
          return;
      }
  
      const requestData = {
          product_id: currentProductId,
          buyer_id: buyerId,  
          rated_stars: currentRating  
      };
  
      fetch("/rate", {
          method: "POST",
          headers: {
              "Content-Type": "application/json"
          },
          body: JSON.stringify(requestData)
      })
      .then(response => response.json())
      .then(data => {
          alert(data.message);
  
          const rateButton = document.querySelector(`button[data-value="${currentProductId}"]`);
          rateButton.innerHTML = `Rated: ${currentRating} &#9733;`;
          rateButton.disabled = true; 
  
          closeRating(); 
      })
      .catch(error => {
          console.error("Error:", error);
          alert("An error occurred while submitting your rating.");
      });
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