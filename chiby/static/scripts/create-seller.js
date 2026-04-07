const firstContainer = document.querySelector('.sfirst-wave')
const secondContainer = document.querySelector('.ssecond-wave')
const thirdContainer = document.querySelector('.sthird-wave')
const finalContainer = document.querySelector('.sfinal-wave')

const secondOpener = document.getElementById('sopen-wave2')
const thirdOpener = document.getElementById('sopen-wave3')
const lastOpener = document.getElementById('sopen-final-wave')

const back2first = document.getElementById('sopenWave1')
const back2second = document.getElementById('sback2Wave2')
const back2third = document.getElementById('sback2Wave3')

const mainContainer = document.getElementById('sign-up-container2')

const sellerFname = document.getElementById('sfname')
const sellerMname = document.getElementById('smname')
const sellerLname = document.getElementById('slname')
const sellerBirthdate = document.getElementById('sbdate')
const sellerGender = document.getElementById('sgender')
const sellerRegion = document.querySelector('.region')
const sellerProvince = document.querySelector('.prov')
const sellerCity = document.querySelector('.city')
const sellerBrgy = document.querySelector('.brgy')
const sellerPostal = document.getElementById('spostal')
const shopImg = document.getElementById('shopimg')
const shopname = document.getElementById('shopname')
const sellerEmail = document.getElementById('semail')
const sellerContact = document.getElementById('scontact')
const sellerValidId = document.getElementById('valid-id')
const sellerUsername = document.getElementById('snew-username')
const sellerPassword1 = document.getElementById('spassword1')
const sellerPassword2 = document.getElementById('spassword2')

function clearSellerTextBoxes() {
  sellerMname.value = ''
  sellerFname.value = ''
  sellerLname.value = ''
  sellerBirthdate.value = ''
  sellerGender.value = ''
  sellerRegion.value = ''
  sellerProvince.value = ''
  sellerCity.value = ''
  sellerBrgy.value = ''
  sellerPostal.value = ''
  shopImg.value = ''
  shopname.value = ''
  sellerEmail.value = ''
  sellerContact.value = ''
  sellerValidId.value = ''
  sellerUsername.value = ''
  sellerPassword1.value = ''
  sellerPassword2.value = ''
}

function close_registration() {
  loginContainer.style.display = 'block'
  mainContainer.style.display = 'none'
  loginContainer.style.animation = 'goback 0.5s ease'
  firstContainer.style.display = 'block'
  finalContainer.style.display = 'none'
}

const createSellerBtn = document.getElementById('ssubmit_info')

createSellerBtn.addEventListener('click', () => {
  

  const fullname = `${sellerFname.value} ${sellerMname.value} ${sellerLname.value}`
  const address = `Brgy. ${sellerBrgy.value}, ${sellerCity.value}, ${sellerProvince.value}, ${sellerRegion.value}, ${sellerPostal.value}`
  const birthday = sellerBirthdate.value
  const gender = sellerGender.value
  const shopimg = shopImg
  const shopName = shopname.value
  const email = sellerEmail.value
  const contact = sellerContact.value
  const validId = sellerValidId
  const username = sellerUsername.value
  const password1 = sellerPassword1.value
  const password2 = sellerPassword2.value

  const formData = new FormData()
  formData.append('shopimg', shopimg.files[0])
  formData.append('fullname', fullname)
  formData.append('address', address)
  formData.append('birthday', birthday)
  formData.append('gender', gender)
  formData.append('shopname', shopName)
  formData.append('email', email)
  formData.append('contact', contact)
  formData.append('valid_id', validId.files[0])
  formData.append('username', username)
  formData.append('password', password1)


  if (username.length < 2) {
    showNotif(msg='Username must be greater than 2 characters.')
  } else {
    if (password1 == password2) {
      if (password1.length < 8) {
        showNotif(msg='Password must be 8 characters or above.')
      } else {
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
          if (data.data) {
            showNotif(msg='Username already used! please use a different username.')
          }
          else {
            console.log('success')
            fetch('/create_seller_account', {
              method: 'POST',
              body: formData,
            })
            .then(response => response.json())
            .then(data => {
              if(data.message) {
                showSuccess(msg='Information submitted successfully! Please wait for admins approval.')
                clearSellerTextBoxes()
                close_registration()
                mainContainer.style.height = '630px'
                
              } else {
                console.log('good')
              }
            })

          }
        })
        
      }
    } else {
      showNotif(msg='Password does not match! please try again.')
    }
  }

})


document.querySelector('.sel').addEventListener('click', () => {
  loginContainer.style.display = 'none'
  mainContainer.style.display = 'block'
  optionContainer.style.display = 'none'
  mainContainer.style.animation = 'go2signUpSeller 0.5s ease'

})

secondOpener.addEventListener('click', () => {

  const fname = sellerFname.value
  const lname = sellerLname.value
  const bdate = sellerBirthdate.value
  const gender = sellerGender.value

  if (fname == '' || lname == '' || bdate == '' || gender == '') {
    console.log(fname, lname, bdate, gender)
    showNotif(msg='Please fill up all fields to continue.')
  }  else {
    secondContainer.style.display = 'block'
    firstContainer.style.display = 'none'
    console.log(fname, lname, bdate, gender)
  }

  
})

thirdOpener.addEventListener('click', () => {

  const region = sellerRegion.value
  const prov = sellerProvince.value
  const city = sellerCity.value
  const brgy = sellerBrgy.value
  const postal = sellerPostal.value

  if (region == '' || prov == '' || city == '' || brgy == '' || postal == '') {
    showNotif(msg='Please fill up all fields to continue.')
  } else {
    thirdContainer.style.display = 'block'
    secondContainer.style.display = 'none'
  }

  
})



lastOpener.addEventListener('click', () => {

  const shopimg = shopImg.value
  const shopName =shopname.value
  const email = sellerEmail.value
  const contact = sellerContact.value
  const validId = sellerValidId.value

  if (shopimg == '' || shopName == '' || email == '' || contact == '' || validId == '') {
    showNotif(msg='Please fill up all required fields to continue.')
  } else {
    fetch('/existing_seller', {
      method: 'POST',
      headers: {
        'Content-type': 'application/json',
      },
      body: JSON.stringify(
        {shopName, email, contact}
      )
    })
    .then(response => response.json())
    .then(data => {
      if(data.message == 'email') {
        showNotif(msg='Email already used! please use a different email.')
      } else if (data.message == 'contact') {
        showNotif(msg='Contact number already used! please use a different number.')
      } else if (data.message == 'shopname') {
        showNotif(msg='Shop name already used! please use a different Shop name')
      } else {
        finalContainer.style.display = 'block'
        thirdContainer.style.display = 'none'
        mainContainer.style.height = '480px'
        mainContainer.style.animation = 'widenUp 0.5s ease'
      }
    })

    
  }

  
})



back2first.addEventListener('click', () => {
  secondContainer.style.display = 'none'
  firstContainer.style.display = 'block'
})


back2second.addEventListener('click', () => {
  thirdContainer.style.display = 'none'
  secondContainer.style.display = 'block'
})
back2third.addEventListener('click', () => {
  finalContainer.style.display = 'none'
  thirdContainer.style.display = 'block'
  mainContainer.style.height = '630px'

  mainContainer.style.animation = 'getBig 0.5s ease'
})

const signInOpener = document.querySelector('.open-sign-in2')
signInOpener.addEventListener('click', () => {
  loginContainer.style.display = 'block'
  mainContainer.style.display = 'none'
  

  loginContainer.style.animation = 'goback 0.5s ease'
})

const regionDropdown1 = document.getElementById('sregions');
const provinceDropdown1 = document.getElementById('sprovinces');
const municipalityDropdown1 = document.getElementById('smunicipalities');
const barangayDropdown1 = document.getElementById('sbarangays');

function loadRegions1() {
  fetch("/chiby/static/json/table_region.json")
    .then(function(response) {
      return response.json();
    })
    .then(function(regions) {
      let regionsOptions = "<option value='#'>Select Region</option>";

      regions.forEach(function(region) {
        regionsOptions += `<option value="${region.region_name}" data-value1="${region.region_id}">${region.region_name}</option>`;
      });

      regionDropdown1.innerHTML = regionsOptions;
    })
    .catch(function(error) {
      console.error('Error loading regions:', error);
    });
}


function loadProvinces(selectedRegionId) {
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

      provinceDropdown1.innerHTML = provinceOptions;
    })
    .catch(function(error) {
      console.error('Error loading provinces:', error);
    });
}


function loadMunicipalities(selectedProvinceId) {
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

      municipalityDropdown1.innerHTML = cityOptions; // Populate the provinces dropdown
    })
    .catch(function(error) {
      console.error('Error loading provinces:', error);
    });
}

function loadBarangays(selectedCityID) {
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

      barangayDropdown1.innerHTML = brgyOptions; // Populate the provinces dropdown
    })
    .catch(function(error) {
      console.error('Error loading provinces:', error);
    });
}



regionDropdown1.addEventListener('change', function() {
  const selectedRegionName = regionDropdown1.value;

  const selectedOption = regionDropdown1.options[regionDropdown1.selectedIndex];
  const selectedRegionId = selectedOption.getAttribute('data-value1');


  console.log(selectedRegionId);
  console.log(selectedRegionName);

  if (selectedRegionId !== "#") {
    loadProvinces(selectedRegionId); 
  } else {
    provinceDropdown1.innerHTML = "<option value='#'>Select Province</option>";
  }
});
provinceDropdown1.addEventListener('change', function() {
  const selectedProvinceName = provinceDropdown1.value;

  const selectedOption = provinceDropdown1.options[provinceDropdown1.selectedIndex];
  const selectedProvinceId = selectedOption.getAttribute('data-value1');
  console.log(selectedProvinceName)
  console.log(selectedProvinceId)

  if (selectedProvinceId !== "#") {
    loadMunicipalities(selectedProvinceId)
  } else {
    municipalityDropdown1.innerHTML = "<option value='#'>Select Province</option>";
  }
});
municipalityDropdown1.addEventListener('change', function() {
  const selectedCityName = municipalityDropdown1.value;

  const selectedOption = municipalityDropdown1.options[municipalityDropdown1.selectedIndex];
  const selectedCityID = selectedOption.getAttribute('data-value1');
  console.log(selectedCityName)
  console.log(selectedCityID)

  if (selectedCityID !== "#") {
    loadBarangays(selectedCityID)
  } else {
    barangayDropdown1.innerHTML = "<option value='#'>Select Province</option>";
  }
});



loadRegions1();

