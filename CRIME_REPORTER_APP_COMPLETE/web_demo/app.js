// Sample crime data
let crimeReports = [
    {
        id: 1,
        type: 'theft',
        title: 'Theft',
        description: 'Bike stolen from parking area near the market. Black color Hero Honda bike.',
        location: 'Main Street, Village Center',
        reporter: 'Rajesh Kumar',
        date: '2024-12-15 10:30 AM',
        status: 'pending',
        image: null
    },
    {
        id: 2,
        type: 'accident',
        title: 'Accident',
        description: 'Minor road accident occurred at the highway junction. Two vehicles involved.',
        location: 'Highway Junction',
        reporter: 'Priya Sharma',
        date: '2024-12-14 05:15 PM',
        status: 'investigating',
        image: null
    },
    {
        id: 3,
        type: 'harassment',
        title: 'Harassment',
        description: 'Complaint regarding harassment at the community center. Issue has been resolved.',
        location: 'Community Center',
        reporter: 'Anonymous',
        date: '2024-12-13 02:00 PM',
        status: 'resolved',
        image: null
    }
];

let currentFilter = 'all';
let currentUser = null;

// Initialize app
window.addEventListener('DOMContentLoaded', () => {
    // Show splash screen for 2 seconds
    setTimeout(() => {
        showScreen('language-screen');
    }, 2000);
});

function showScreen(screenId) {
    document.querySelectorAll('.screen').forEach(screen => {
        screen.classList.remove('active');
    });
    document.getElementById(screenId).classList.add('active');

    if (screenId === 'home-screen') {
        renderCrimeList();
    }
}

function selectLanguage(lang) {
    updateLanguage(lang);
    localStorage.setItem('selectedLanguage', lang);
    showScreen('login-screen');
}

function showLanguageMenu() {
    showScreen('language-screen');
}

function togglePassword(inputId) {
    const input = document.getElementById(inputId);
    const icon = input.nextElementSibling;

    if (input.type === 'password') {
        input.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        input.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
}

function handleLogin(event) {
    event.preventDefault();
    const email = event.target.querySelector('input[type="email"]').value;

    // Simulate login
    currentUser = {
        name: email.split('@')[0],
        email: email
    };

    localStorage.setItem('currentUser', JSON.stringify(currentUser));
    showScreen('home-screen');
}

function handleRegister(event) {
    event.preventDefault();
    const formData = new FormData(event.target);

    // Simulate registration
    currentUser = {
        name: formData.get('name') || event.target.querySelector('input[type="text"]').value,
        email: event.target.querySelector('input[type="email"]').value
    };

    localStorage.setItem('currentUser', JSON.stringify(currentUser));
    showScreen('home-screen');
}

function handleLogout() {
    currentUser = null;
    localStorage.removeItem('currentUser');
    showScreen('login-screen');
}

function filterCrimes(type) {
    currentFilter = type;

    // Update active chip
    document.querySelectorAll('.chip').forEach(chip => {
        chip.classList.remove('active');
    });
    event.target.classList.add('active');

    renderCrimeList();
}

function renderCrimeList() {
    const crimeList = document.getElementById('crime-list');

    let filteredCrimes = crimeReports;
    if (currentFilter !== 'all') {
        filteredCrimes = crimeReports.filter(crime => crime.type === currentFilter);
    }

    if (filteredCrimes.length === 0) {
        crimeList.innerHTML = `
            <div class="empty-state">
                <i class="fas fa-inbox"></i>
                <p data-translate="no_reports">${translations[currentLanguage].no_reports}</p>
            </div>
        `;
        return;
    }

    crimeList.innerHTML = filteredCrimes.map(crime => {
        const icon = getCrimeIcon(crime.type);
        const statusClass = `status-${crime.status}`;
        const statusText = translations[currentLanguage][crime.status];

        return `
            <div class="crime-card">
                <div class="crime-header">
                    <div class="crime-icon-container">
                        <i class="fas ${icon} crime-icon"></i>
                    </div>
                    <div class="crime-info">
                        <div class="crime-title">${translations[currentLanguage][crime.type]}</div>
                        <div class="crime-date">
                            <i class="fas fa-clock"></i>
                            ${crime.date}
                        </div>
                    </div>
                    <div class="status-badge ${statusClass}">${statusText}</div>
                </div>
                ${crime.image ? `<img src="${crime.image}" alt="Evidence" class="crime-image">` : ''}
                <div class="crime-body">
                    <p class="crime-description">${crime.description}</p>
                    <div class="crime-location">
                        <i class="fas fa-map-marker-alt"></i>
                        ${crime.location}
                    </div>
                    <div class="crime-reporter">
                        <i class="fas fa-user"></i>
                        ${translations[currentLanguage].reported_by}: ${crime.reporter}
                    </div>
                </div>
            </div>
        `;
    }).join('');
}

function getCrimeIcon(type) {
    const icons = {
        theft: 'fa-shopping-bag',
        accident: 'fa-car-crash',
        harassment: 'fa-exclamation-triangle',
        violence: 'fa-gavel',
        property_damage: 'fa-home',
        missing_person: 'fa-search',
        other: 'fa-flag'
    };
    return icons[type] || 'fa-flag';
}

function getCurrentLocation() {
    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(
            (position) => {
                const lat = position.coords.latitude.toFixed(4);
                const lon = position.coords.longitude.toFixed(4);
                document.getElementById('location').value = `Lat: ${lat}, Long: ${lon}`;
            },
            (error) => {
                alert('Unable to get location. Please enter manually.');
            }
        );
    } else {
        alert('Geolocation is not supported by this browser.');
    }
}

function capturePhoto() {
    // Create file input for photo
    const input = document.createElement('input');
    input.type = 'file';
    input.accept = 'image/*';
    input.capture = 'camera';

    input.onchange = (event) => {
        const file = event.target.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = (e) => {
                const preview = document.getElementById('photo-preview');
                const img = document.getElementById('preview-img');
                img.src = e.target.result;
                preview.style.display = 'block';
            };
            reader.readAsDataURL(file);
        }
    };

    input.click();
}

function handleReportSubmit(event) {
    event.preventDefault();

    const type = document.getElementById('crime-type').value;
    const description = document.getElementById('description').value;
    const location = document.getElementById('location').value;
    const victimName = document.getElementById('victim-name').value;
    const victimPhone = document.getElementById('victim-phone').value;
    const previewImg = document.getElementById('preview-img').src;

    const newReport = {
        id: crimeReports.length + 1,
        type: type,
        title: type.charAt(0).toUpperCase() + type.slice(1),
        description: description,
        location: location,
        reporter: currentUser?.name || 'Anonymous',
        date: new Date().toLocaleString(),
        status: 'pending',
        image: previewImg.startsWith('data:') ? previewImg : null
    };

    crimeReports.unshift(newReport);

    // Reset form
    event.target.reset();
    document.getElementById('photo-preview').style.display = 'none';

    // Show success message
    alert(translations[currentLanguage].report_submitted);

    // Go to home screen
    showScreen('home-screen');
}

// Load saved language on page load
const savedLang = localStorage.getItem('selectedLanguage');
if (savedLang) {
    updateLanguage(savedLang);
}

// Load saved user
const savedUser = localStorage.getItem('currentUser');
if (savedUser) {
    currentUser = JSON.parse(savedUser);
}
