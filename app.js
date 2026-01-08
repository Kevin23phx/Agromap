// ========================================
// BURKINDI AGRO MAP - Application Logic
// ========================================

// Screen Navigation System
function navigateTo(screenId) {
  // Hide all screens
  const screens = document.querySelectorAll('.screen');
  screens.forEach(screen => {
    screen.classList.remove('active');
  });
  
  // Show target screen
  const targetScreen = document.getElementById(screenId);
  if (targetScreen) {
    targetScreen.classList.add('active');
    
    // Update bottom navigation visibility and active state
    updateBottomNav(screenId);
    
    // Scroll to top
    window.scrollTo(0, 0);
  }
}

// Bottom Navigation Management
function updateBottomNav(screenId) {
  const bottomNav = document.getElementById('bottomNav');
  const navItems = bottomNav.querySelectorAll('.nav-item');
  
  // Screens that should show bottom navigation
  const screensWithBottomNav = ['dashboard', 'map', 'announcements', 'jobDetail', 'training', 'equipment'];
  
  if (screensWithBottomNav.includes(screenId)) {
    bottomNav.style.display = 'flex';
    
    // Update active state
    navItems.forEach(item => item.classList.remove('active'));
    
    // Map screen IDs to nav items
    const navMapping = {
      'dashboard': 0,
      'map': 0,
      'announcements': 1,
      'jobDetail': 1,
      'training': 2,
      'equipment': 3
    };
    
    const activeIndex = navMapping[screenId];
    if (activeIndex !== undefined && navItems[activeIndex]) {
      navItems[activeIndex].classList.add('active');
    }
  } else {
    bottomNav.style.display = 'none';
  }
}

// Tab Switching
function switchTab(tabElement, tabId) {
  // Remove active class from all tabs
  const tabs = tabElement.parentElement.querySelectorAll('.tab');
  tabs.forEach(tab => tab.classList.remove('active'));
  
  // Add active class to clicked tab
  tabElement.classList.add('active');
  
  // Here you would typically load different content based on tabId
  console.log('Switched to tab:', tabId);
}

// Filter Chip Toggle
function toggleChip(chipElement) {
  chipElement.classList.toggle('active');
  
  // Here you would typically filter content based on active chips
  const activeChips = document.querySelectorAll('.chip.active');
  console.log('Active filters:', Array.from(activeChips).map(chip => chip.textContent));
}

// Form Handling
function handleSignup(event) {
  event.preventDefault();
  
  const fullName = document.getElementById('fullName').value;
  const phone = document.getElementById('phone').value;
  const email = document.getElementById('email').value;
  const location = document.getElementById('location').value;
  const password = document.getElementById('password').value;
  const confirmPassword = document.getElementById('confirmPassword').value;
  
  // Basic validation
  if (password !== confirmPassword) {
    alert('Les mots de passe ne correspondent pas!');
    return;
  }
  
  if (password.length < 6) {
    alert('Le mot de passe doit contenir au moins 6 caractères!');
    return;
  }
  
  // Simulate successful signup
  console.log('Signup data:', { fullName, phone, email, location });
  alert('Compte créé avec succès! Bienvenue sur BURKINDI AGRO MAP');
  
  // Navigate to dashboard
  navigateTo('dashboard');
}

function handleLogin(event) {
  event.preventDefault();
  
  const loginEmail = document.getElementById('loginEmail').value;
  const loginPassword = document.getElementById('loginPassword').value;
  
  // Simulate successful login
  if (loginEmail && loginPassword) {
    console.log('Login data:', { loginEmail });
    alert('Connexion réussie! Bienvenue!');
    navigateTo('dashboard');
  } else {
    alert('Veuillez remplir tous les champs!');
  }
}

// Initialize Background Images
function initBackgroundImages() {
  // Landing page hero section
  const heroSection = document.getElementById('heroSection');
  if (heroSection) {
    heroSection.style.backgroundImage = "url('/home/oem/.gemini/antigravity/brain/e27fce7c-18f2-4337-8b79-23d6f06e40eb/hero_landing_1767902871605.png')";
  }
  
  // Dashboard banner
  const dashboardBanner = document.getElementById('dashboardBanner');
  if (dashboardBanner) {
    dashboardBanner.style.backgroundImage = "url('/home/oem/.gemini/antigravity/brain/e27fce7c-18f2-4337-8b79-23d6f06e40eb/hero_dashboard_1767902899276.png')";
  }
  
  // Map container - create a simple map background
  const mapContainer = document.getElementById('mapContainer');
  if (mapContainer) {
    // Create a gradient that looks like a map
    mapContainer.style.background = 'linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 50%, #a5d6a7 100%)';
    
    // Add subtle map texture
    mapContainer.innerHTML = `
      <svg width="100%" height="100%" style="position: absolute; top: 0; left: 0; opacity: 0.1;">
        <pattern id="grid" width="40" height="40" patternUnits="userSpaceOnUse">
          <path d="M 40 0 L 0 0 0 40" fill="none" stroke="#666" stroke-width="0.5"/>
        </pattern>
        <rect width="100%" height="100%" fill="url(#grid)" />
      </svg>
      <div style="position: absolute; top: 15%; left: 30%; font-size: 12px; color: #666; font-weight: bold;">Koudougou</div>
      <div style="position: absolute; top: 40%; left: 20%; font-size: 12px; color: #666; font-weight: bold;">Boromo</div>
      <div style="position: absolute; top: 55%; left: 75%; font-size: 12px; color: #666; font-weight: bold;">Manga</div>
      <div class="map-marker green" style="top: 30%; left: 50%;"></div>
      <div class="map-marker" style="top: 20%; left: 35%;"></div>
      <div class="map-marker green" style="top: 45%; left: 70%;"></div>
      <div class="map-marker green" style="top: 60%; left: 80%;"></div>
    `;
  }
}

// Smooth Scroll to Top
function scrollToTop() {
  window.scrollTo({
    top: 0,
    behavior: 'smooth'
  });
}

// Add hover animations to cards
function initCardAnimations() {
  const cards = document.querySelectorAll('.card, .job-card, .equipment-card, .training-item, .menu-card');
  
  cards.forEach(card => {
    card.addEventListener('mouseenter', function() {
      this.style.transform = 'translateY(-4px)';
    });
    
    card.addEventListener('mouseleave', function() {
      this.style.transform = 'translateY(0)';
    });
  });
}

// Mock Data (for demonstration)
const mockJobs = [
  {
    id: 1,
    title: 'Technicien agricole',
    location: 'Koudougou',
    type: 'CDD - 6 mois',
    description: 'Supervision technique des cultures et entretien du matériel'
  },
  {
    id: 2,
    title: 'Ouvrier maraîcher',
    location: 'Ouagadougou',
    type: 'CDI',
    description: 'Travail dans une ferme maraîchère biologique'
  }
];

const mockTraining = [
  {
    category: 'Gestion de ferme',
    courses: [
      { title: 'Techniques de culture', type: 'Vidéo', duration: '8 minutes' }
    ]
  },
  {
    category: 'Gestion financière',
    courses: [
      { title: 'Budget et comptabilité', type: 'PDF', duration: '15 pages' }
    ]
  }
];

const mockEquipment = [
  {
    name: 'Motoculteur',
    location: 'Boromo',
    available: true
  },
  {
    name: 'Pompe d\'irrigation',
    location: 'Zinaré',
    available: true
  }
];

// Search Functionality
function initSearch() {
  const searchInputs = document.querySelectorAll('.search-input');
  
  searchInputs.forEach(input => {
    input.addEventListener('input', function(e) {
      const searchTerm = e.target.value.toLowerCase();
      console.log('Searching for:', searchTerm);
      
      // Here you would filter the visible content
      // For now, just log the search term
    });
  });
}

// Add click handlers for reserve buttons
function initReserveButtons() {
  const reserveButtons = document.querySelectorAll('.reserve-button');
  
  reserveButtons.forEach(button => {
    button.addEventListener('click', function(e) {
      e.stopPropagation();
      alert('Demande de réservation envoyée! Nous vous contacterons bientôt.');
    });
  });
}

// Add click handlers for play buttons
function initPlayButtons() {
  const playButtons = document.querySelectorAll('.play-button');
  
  playButtons.forEach(button => {
    button.addEventListener('click', function(e) {
      e.stopPropagation();
      const trainingItem = this.closest('.training-item');
      const trainingTitle = trainingItem.querySelector('.training-title').textContent;
      alert(`Lancement de: ${trainingTitle}`);
    });
  });
}

// Initialize application
document.addEventListener('DOMContentLoaded', function() {
  console.log('BURKINDI AGRO MAP - Application initialized');
  
  // Set up background images
  initBackgroundImages();
  
  // Initialize card animations
  initCardAnimations();
  
  // Initialize search functionality
  initSearch();
  
  // Initialize button handlers
  initReserveButtons();
  initPlayButtons();
  
  // Show landing page by default
  navigateTo('landing');
  
  // Add keyboard navigation (escape to go back)
  document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') {
      const currentScreen = document.querySelector('.screen.active');
      if (currentScreen && currentScreen.id !== 'landing') {
        const backButton = currentScreen.querySelector('.header-back');
        if (backButton) {
          backButton.click();
        }
      }
    }
  });
  
  // Prevent zoom on double tap (mobile)
  let lastTouchEnd = 0;
  document.addEventListener('touchend', function(e) {
    const now = Date.now();
    if (now - lastTouchEnd <= 300) {
      e.preventDefault();
    }
    lastTouchEnd = now;
  }, false);
});

// Add smooth transitions when showing/hiding elements
function fadeIn(element, duration = 300) {
  element.style.opacity = 0;
  element.style.display = 'block';
  
  let start = null;
  function animate(timestamp) {
    if (!start) start = timestamp;
    const progress = timestamp - start;
    element.style.opacity = Math.min(progress / duration, 1);
    
    if (progress < duration) {
      requestAnimationFrame(animate);
    }
  }
  
  requestAnimationFrame(animate);
}

function fadeOut(element, duration = 300) {
  element.style.opacity = 1;
  
  let start = null;
  function animate(timestamp) {
    if (!start) start = timestamp;
    const progress = timestamp - start;
    element.style.opacity = 1 - Math.min(progress / duration, 1);
    
    if (progress < duration) {
      requestAnimationFrame(animate);
    } else {
      element.style.display = 'none';
    }
  }
  
  requestAnimationFrame(animate);
}

// Add loading animation
function showLoading() {
  const loadingDiv = document.createElement('div');
  loadingDiv.id = 'loading';
  loadingDiv.style.cssText = `
    position: fixed;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    background: rgba(45, 80, 22, 0.95);
    color: white;
    padding: 20px 40px;
    border-radius: 12px;
    font-size: 16px;
    font-weight: 600;
    z-index: 10000;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
  `;
  loadingDiv.textContent = 'Chargement...';
  document.body.appendChild(loadingDiv);
  
  return loadingDiv;
}

function hideLoading(loadingDiv) {
  if (loadingDiv && loadingDiv.parentNode) {
    fadeOut(loadingDiv, 200);
    setTimeout(() => {
      if (loadingDiv.parentNode) {
        loadingDiv.parentNode.removeChild(loadingDiv);
      }
    }, 200);
  }
}

// Analytics and tracking (placeholder)
function trackPageView(screenId) {
  console.log('Page view:', screenId);
  // Here you would send analytics to your backend
}

// Offline detection
window.addEventListener('online', () => {
  console.log('Connection restored');
});

window.addEventListener('offline', () => {
  console.log('Connection lost');
  alert('Connexion internet perdue. Certaines fonctionnalités peuvent être limitées.');
});

// Export functions for global use
window.navigateTo = navigateTo;
window.switchTab = switchTab;
window.toggleChip = toggleChip;
window.handleSignup = handleSignup;
window.handleLogin = handleLogin;
