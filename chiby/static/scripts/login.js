const createAccountBtn = document.querySelector('.goto-create-account')
const createAccountOption = document.querySelector('.sign-up-option-container')
const closeAccountOption = document.querySelector('.close-btn')



createAccountBtn.addEventListener('click', () => {
  createAccountOption.style.display = 'flex'
})

closeAccountOption.addEventListener('click', () => {
  createAccountOption.style.display = 'none'
})

const regionDropdown = document.getElementById('regions');
const provinceDropdown = document.getElementById('provinces');
const municipalityDropdown = document.getElementById('municipalities');
const barangayDropdown = document.getElementById('barangays');

function loadRegions() {
  fetch("/chiby/static/json/table_region.json")
    .then(function(response) {
      return response.json();
    })
    .then(function(regions) {
      let regionsOptions = "<option value='#'>Select Region</option>";

      regions.forEach(function(region) {
        regionsOptions += `<option value="${region.region_name}" data-value1="${region.region_id}">${region.region_name}</option>`;
      });

      regionDropdown.innerHTML = regionsOptions;
    })
    .catch(function(error) {
      console.error('Error loading regions:', error);
    });
}


function loadProvinces1(selectedRegionId) {
  console.log('Selected Region ID:', selectedRegionId);

  fetch("/chiby/static/json/table_province.json")
    .then(function(response) {
      return response.json();
    })
    .then(function(provinces) {
      const filteredProvinces = provinces.filter(function(province) {
        return province.region_id === parseInt(selectedRegionId);
      });

      let provinceOptions = "<option value='#'>Select Province</option>";

      if (filteredProvinces.length > 0) {
        filteredProvinces.forEach(function(province) {
          provinceOptions += `<option value="${province.province_name}" data-value1="${province.province_id}">${province.province_name}</option>`;
        });
      } else {
        provinceOptions += "<option value='#'>No Provinces Available</option>";
      }

      provinceDropdown.innerHTML = provinceOptions;
    })
    .catch(function(error) {
      console.error('Error loading provinces:', error);
    });
}


function loadMunicipalities1(selectedProvinceId) {
  console.log('Selected Region ID:', selectedProvinceId);

  fetch("/chiby/static/json/table_municipality.json")
    .then(function(response) {
      return response.json();
    })
    .then(function(municipalities) {
      const filteredCities = municipalities.filter(function(city) {
        return city.province_id === parseInt(selectedProvinceId);
      });

      let cityOptions = "<option value='#'>Select Municipality</option>";

      if (filteredCities.length > 0) {
        filteredCities.forEach(function(city) {
          cityOptions += `<option value="${city.municipality_name}" data-value1="${city.municipality_id}">${city.municipality_name}</option>`;
        });
      } else {
        cityOptions += "<option value='#'>No Municipalities Available</option>";
      }

      municipalityDropdown.innerHTML = cityOptions; // Populate the provinces dropdown
    })
    .catch(function(error) {
      console.error('Error loading provinces:', error);
    });
}

function loadBarangays1(selectedCityID) {
  console.log('Selected Region ID:', selectedCityID);

  fetch("/chiby/static/json/table_barangay.json")
    .then(function(response) {
      return response.json();
    })
    .then(function(barangays) {
      const filteredBarangays = barangays.filter(function(brgy) {
        return brgy.municipality_id === parseInt(selectedCityID);
      });

      let brgyOptions = "<option value='#'>Select Barangay</option>";

      if (filteredBarangays.length > 0) {
        filteredBarangays.forEach(function(brgy) {
          brgyOptions += `<option value="${brgy.barangay_name}">${brgy.barangay_name}</option>`;
        });
      } else {
        brgyOptions += "<option value='#'>No Provinces Available</option>";
      }

      barangayDropdown.innerHTML = brgyOptions; // Populate the provinces dropdown
    })
    .catch(function(error) {
      console.error('Error loading provinces:', error);
    });
}



regionDropdown.addEventListener('change', function() {
  const selectedRegionName = regionDropdown.value;

  const selectedOption = regionDropdown.options[regionDropdown.selectedIndex];
  const selectedRegionId = selectedOption.getAttribute('data-value1');


  console.log(selectedRegionId);
  console.log(selectedRegionName);

  if (selectedRegionId !== "#") {
    loadProvinces1(selectedRegionId); 
  } else {
    provinceDropdown.innerHTML = "<option value='#'>Select Province</option>";
  }
});
provinceDropdown.addEventListener('change', function() {
  const selectedProvinceName = provinceDropdown.value;

  const selectedOption = provinceDropdown.options[provinceDropdown.selectedIndex];
  const selectedProvinceId = selectedOption.getAttribute('data-value1');
  console.log(selectedProvinceName)
  console.log(selectedProvinceId)

  if (selectedProvinceId !== "#") {
    loadMunicipalities1(selectedProvinceId)
  } else {
    municipalityDropdown.innerHTML = "<option value='#'>Select Province</option>";
  }
});
municipalityDropdown.addEventListener('change', function() {
  const selectedCityName = municipalityDropdown.value;

  const selectedOption = municipalityDropdown.options[municipalityDropdown.selectedIndex];
  const selectedCityID = selectedOption.getAttribute('data-value1');
  console.log(selectedCityName)
  console.log(selectedCityID)

  if (selectedCityID !== "#") {
    loadBarangays1(selectedCityID)
  } else {
    barangayDropdown.innerHTML = "<option value='#'>Select Province</option>";
  }
});



loadRegions();

const openWave2Btn = document.getElementById('open-wave2')
const openWave3Btn = document.getElementById('open-wave3')
const openFinalWaveBtn = document.getElementById('open-final-wave')

const back2Wave1 = document.getElementById('openWave1')
const back2Wave2 = document.getElementById('back2Wave2')
const back2Wave3 = document.getElementById('back2Wave3')

const wave1Container = document.querySelector('.first-wave')
const wave2Container = document.querySelector('.second-wave')
const wave3Container = document.querySelector('.third-wave')
const finalWaveContainer = document.querySelector('.final-wave')

const mainSignUpContainer = document.getElementById('sign-up-container')

const alertContent = document.querySelector('.notifier')
const alertMsg = document.querySelector('.notif-msg')
console.log(alertContent)

const fname = document.getElementById('fname')
const mname = document.getElementById('mname')
const lname = document.getElementById('lname')
const bdate = document.getElementById('bdate')
const gender = document.getElementById('gender')
const regionInput = document.getElementById('regions')
const provinceInput = document.getElementById('provinces')
const cityInput = document.getElementById('municipalities')
const brgyInput = document.getElementById('barangays')
const postalInput = document.getElementById('postal')
const emailInput = document.getElementById('email')
const contactInput = document.getElementById('contact')
const pfpImgInput = document.getElementById('pfp-img')
const newUsernameInput = document.getElementById('new-username')
const newPaswordInput = document.getElementById('password1')
const newPaswordInput2 = document.getElementById('password2')

openWave2Btn.addEventListener('click', () => {
  if(fname.value == '' || lname.value == '' || bdate.value == '' || gender.value == '') {
    showNotif(msg='Please fill up all fields to continue.')
  } else {
    wave1Container.style.display = 'none'
    wave2Container.style.display = 'block'
  }

})

function showNotif(msg) {
  alertContent.style.display = 'flex'
  alertMsg.innerText = msg
  closeNotif()
}

function closeNotif() {
  setTimeout(() => {
    alertContent.style.display = 'none'
    
  }, 3000)
}

const successNotier = document.getElementById('success-note')
const successMsg = document.getElementById('succ-msg')

function showSuccess(msg) {
  successNotier.style.display = 'flex'
  successMsg.innerText = msg
  closeMsg()
}
function closeMsg() {
  setTimeout(() => {
    successNotier.style.display = 'none'
  }, 3000)
}

openWave3Btn.addEventListener('click', () => {
  if (regionInput.value == '' || provinceInput.value == '' || cityInput.value == '' || brgyInput.value == '' || postalInput.value == '') {
    showNotif(msg='Please fill up all fields to continue.')
  } else {
    wave2Container.style.display = 'none'
    wave3Container.style.display = 'block'
    mainSignUpContainer.style.height = '550px'
    mainSignUpContainer.style.animation = 'change2 0.5s ease'
  }

  
})

openFinalWaveBtn.addEventListener('click', () => {
  const emailValue = emailInput.value
  const contactValue = contactInput.value
  const pfpInput = pfpImgInput.value

  if (contactValue == '' || emailValue == '' || pfpInput == '') {
    showNotif(msg='Please fill up all fields!')
  } else {
    fetch('/existing_account_checker', {
      method: 'POST',
      headers: {
        'Content-type': 'application/json',
      },
      body: JSON.stringify(
        {emailValue, contactValue}
      )
      
    })
    .then(response => response.json())
    .then(data => {
      if (data.account == 'email') {
        showNotif(msg='Email alread used! please use a different email.')
      }
      else if (data.account == 'contact') {
        showNotif(msg='Contact number already used! please use a different contact.')
      }
      else {
        wave3Container.style.display = 'none'
        finalWaveContainer.style.display = 'block'
      }
    })

  }

  
})

function clearTexboxes() {
  fname.value = ''
  mname.value = ''
  lname.value = ''
  brgyInput.value = ''
  cityInput.value = ''
  provinceInput.value = ''
  regionInput.value = ''
  postalInput.value = ''
  bdate.value = ''
  gender.value = ''
  contactInput.value = ''
  emailInput.value = ''
  newUsernameInput.value = ''
  newPaswordInput.value = ''
  newPaswordInput2.value = ''
}

document.getElementById('submit_info').addEventListener('click', () => {
  const fullname = `${fname.value} ${mname.value} ${lname.value}`
  const address = `Brgy. ${brgyInput.value}, ${cityInput.value}, ${provinceInput.value}, ${regionInput.value}, ${postalInput.value}`
  const bdateValue = bdate.value
  const genderValue = gender.value
  const contactValue = contactInput.value
  const emailValue = emailInput.value
  const newUsernameValue = newUsernameInput.value
  const password1Value = newPaswordInput.value
  const password2Value = newPaswordInput2.value
  const pfp = pfpImgInput

  const formData = new FormData()
  formData.append('fullname', fullname)
  formData.append('address', address)
  formData.append('bdate', bdateValue)
  formData.append('gender', genderValue)
  formData.append('contact', contactValue)
  formData.append('email', emailValue)
  formData.append('username', newUsernameValue)
  formData.append('password', password1Value)
  formData.append('pfp_img', pfp.files[0])
  

  if(newUsernameValue.length < 2) {
    showNotif(msg='Username must be 2 characters or above.')
  } else {
    if(password1Value != password2Value) {
      showNotif(msg='Password does not match! please try again.')
    } else {
      if(password1Value.length < 8) {
        showNotif(msg='Password must be 8 characters or above.')
      } else {
        const username = newUsernameValue
        fetch('/check_username', {
          method: 'POST',
          headers: {
            'Content-type': 'application/json',
          },
          body: JSON.stringify(
            {username}
          )
        })
        .then(response => response.json())
        .then(data => {
          if(data.data) {
            showNotif(msg='Username already used! please use different username')
          } else {
            fetch('/create_buyer_account', {
              method: 'POST',
              body: formData,
            })
            .then(response => response.json())
            .then(data => {
              if(data.success) {

                showSuccess(msg='Account created successfully!')
                clearTexboxes()
                mainSignUpContainer.style.display = 'none'
                loginContainer.style.display = 'block'
                loginContainer.style.animation = 'openFromSignUp 0.5s ease'
                mainSignUpContainer.style.height = '700px'
                finalWaveContainer.style.display = 'none'
                wave1Container.style.display = 'block'
                
              } else {
                alert('2')
              }
            })
          }
        })
      }
    }
  }



})



back2Wave1.addEventListener('click', () => {
  wave2Container.style.display = 'none'
  wave1Container.style.display = 'block'
  
})

back2Wave2.addEventListener('click', () => {
  wave3Container.style.display = 'none'
  wave2Container.style.display = 'block'
  mainSignUpContainer.style.height = '700px'
  mainSignUpContainer.style.animation = 'change 0.5s ease'
})
back2Wave3.addEventListener('click', () => {
  finalWaveContainer.style.display = 'none'
  wave3Container.style.display = 'block'
})


const openSignUpOpt = document.querySelector('.goto-create-account')
const openSignIn = document.querySelector('.oprn-sign-in')

const openBuyerSignUp = document.querySelector('.buy')

const optionContainer = document.querySelector('.sign-up-option-container')
const loginContainer = document.querySelector('.login-container')

openSignUpOpt.addEventListener('click', () => {
  optionContainer.style.display = 'flex'
})

openBuyerSignUp.addEventListener('click', () => {
  mainSignUpContainer.style.display = 'block';
  loginContainer.style.display = 'none'
  optionContainer.style.display = 'none'

  mainSignUpContainer.style.animation = 'openFromLogin 0.5s ease'
})
openSignIn.addEventListener('click', () => {
  mainSignUpContainer.style.display = 'none'
  loginContainer.style.display = 'block'

  loginContainer.style.animation = 'openFromSignUp 0.5s ease'
})



const loginBtn = document.querySelector('.login-btn')
const input = document.querySelector('.username')
const input2 = document.querySelector('.password')

loginBtn.addEventListener('click', () => {
  const username = document.querySelector('.username').value
  const password = document.querySelector('.password').value

  fetch('/sign_in', {
    method: 'POST',
    headers: {
      'Content-type': 'application/json',
    },
    body: JSON.stringify(
      {username, password}
    )
  })

  .then(response => response.json())
  .then(data => {
    if (data.user == 'buyer') {
      window.location.href = data.redirect_url
    }
    else if (data.user == 'seller') {
      window.location.href = data.redirect_url
    }
    else if (data.user == 'admin') {
      window.location.href = data.redirect_url
    } 
    
    else {
      
      input.style.border = 'solid 1px red'
      input2.style.border = 'solid 1px red'

      showNotif(msg='Account does not recognized! please try again.')
    }

  })
})

input.addEventListener('click', () => {
  input.style.border = 'solid 1px lightgray'
  input2.style.border = 'solid 1px lightgray'
})

input2.addEventListener('click', () => {
  input.style.border = 'solid 1px lightgray'
  input2.style.border = 'solid 1px lightgray'
})