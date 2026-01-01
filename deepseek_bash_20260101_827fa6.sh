touch css/styles.css/* /css/styles.css */

/* === CSS Custom Properties === */
:root {
  /* الألوان */
  --gold: #D4AF37;
  --gold-light: #E6C158;
  --gold-dark: #B8941C;
  --dark: #1a1a1a;
  --dark-light: #2d2d2d;
  --white: #ffffff;
  --gray: #666666;
  --gray-light: #f5f5f5;
  
  /* Typography */
  --font-primary: 'Cairo', sans-serif;
  --font-size-base: 16px;
  --line-height-base: 1.6;
  
  /* Spacing */
  --spacing-xs: 0.25rem;
  --spacing-sm: 0.5rem;
  --spacing-md: 1rem;
  --spacing-lg: 1.5rem;
  --spacing-xl: 2rem;
  
  /* Border Radius */
  --radius-sm: 4px;
  --radius-md: 8px;
  --radius-lg: 16px;
  
  /* Shadows */
  --shadow-sm: 0 2px 4px rgba(0,0,0,0.1);
  --shadow-md: 0 4px 12px rgba(0,0,0,0.15);
  --shadow-lg: 0 8px 24px rgba(0,0,0,0.2);
  
  /* Safe Areas */
  --safe-area-top: env(safe-area-inset-top, 0px);
  --safe-area-bottom: env(safe-area-inset-bottom, 0px);
  --safe-area-left: env(safe-area-inset-left, 0px);
  --safe-area-right: env(safe-area-inset-right, 0px);
  
  /* Reading Mode */
  --reading-font: var(--font-primary);
  --reading-line-height: 1.8;
  --reading-bg: #fefefe;
  --reading-color: #333;
}

/* === Reset & Base === */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

html {
  font-size: var(--font-size-base);
  scroll-behavior: smooth;
}

body {
  font-family: var(--font-primary);
  line-height: var(--line-height-base);
  color: var(--dark);
  background: var(--white);
  overflow-x: hidden;
}

/* === Accessibility === */
.skip-to-main {
  position: absolute;
  top: -40px;
  left: 0;
  background: var(--gold);
  color: var(--dark);
  padding: var(--spacing-md);
  text-decoration: none;
  z-index: 9999;
  transition: top 0.3s;
}

.skip-to-main:focus {
  top: 0;
}

.sr-only {
  position: absolute;
  width: 1px;
  height: 1px;
  padding: 0;
  margin: -1px;
  overflow: hidden;
  clip: rect(0, 0, 0, 0);
  white-space: nowrap;
  border: 0;
}

/* === Header === */
.main-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: var(--spacing-md);
  background: var(--dark);
  color: var(--white);
  position: sticky;
  top: 0;
  z-index: 1000;
  box-shadow: var(--shadow-md);
  padding-top: calc(var(--spacing-md) + var(--safe-area-top));
}

.logo img {
  height: 40px;
  width: auto;
  transition: transform 0.3s;
}

.logo:hover img {
  transform: scale(1.05);
}

/* === Navigation === */
.main-nav ul {
  display: flex;
  list-style: none;
  gap: var(--spacing-lg);
}

.main-nav a {
  color: var(--white);
  text-decoration: none;
  padding: var(--spacing-sm) var(--spacing-md);
  border-radius: var(--radius-sm);
  transition: all 0.3s;
  position: relative;
}

.main-nav a:hover,
.main-nav a[aria-current="page"] {
  background: var(--gold);
  color: var(--dark);
}

.main-nav a[aria-current="page"]::after {
  content: '';
  position: absolute;
  bottom: -4px;
  left: 50%;
  transform: translateX(-50%);
  width: 6px;
  height: 6px;
  background: var(--gold);
  border-radius: 50%;
}

/* === Hero Section === */
.hero {
  position: relative;
  height: 60vh;
  min-height: 400px;
  max-height: 800px;
  overflow: hidden;
}

.hero picture,
.hero img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.hero::after {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(
    135deg,
    rgba(0,0,0,0.8) 0%,
    rgba(0,0,0,0.4) 50%,
    rgba(0,0,0,0.2) 100%
  );
}

/* === Tabs === */
.tabs-container {
  display: flex;
  background: var(--gray-light);
  border-radius: var(--radius-lg) var(--radius-lg) 0 0;
  overflow-x: auto;
  scrollbar-width: none;
}

.tabs-container::-webkit-scrollbar {
  display: none;
}

.tab {
  flex: 1;
  min-width: 120px;
  padding: var(--spacing-lg);
  background: none;
  border: none;
  border-bottom: 3px solid transparent;
  color: var(--gray);
  font-family: var(--font-primary);
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: var(--spacing-sm);
}

.tab:hover {
  color: var(--dark);
  background: rgba(0,0,0,0.05);
}

.tab.active {
  color: var(--gold);
  border-bottom-color: var(--gold);
}

.tab-panel {
  display: none;
  padding: var(--spacing-xl);
  animation: fadeIn 0.3s ease;
}

.tab-panel.active {
  display: block;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* === Course Cards === */
.course-card {
  background: var(--white);
  border-radius: var(--radius-lg);
  padding: var(--spacing-xl);
  margin-bottom: var(--spacing-xl);
  box-shadow: var(--shadow-md);
  transition: transform 0.3s, box-shadow 0.3s;
  border: 1px solid rgba(0,0,0,0.1);
}

.course-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-lg);
}

.course-header h2 {
  color: var(--dark);
  margin-bottom: var(--spacing-sm);
  font-size: 1.5rem;
}

.course-content {
  margin: var(--spacing-lg) 0;
}

.duration {
  display: inline-flex;
  align-items: center;
  gap: var(--spacing-sm);
  background: var(--gold-light);
  color: var(--dark);
  padding: var(--spacing-sm) var(--spacing-md);
  border-radius: var(--radius-md);
  font-size: 0.875rem;
}

.instructor {
  margin-top: var(--spacing-md);
  color: var(--gray);
  font-style: italic;
}

/* === Video Player === */
.video-container {
  position: relative;
  width: 100%;
  margin: var(--spacing-lg) 0;
  border-radius: var(--radius-md);
  overflow: hidden;
  background: var(--dark);
}

.video-container video {
  width: 100%;
  height: auto;
  max-height: 500px;
  display: block;
}

.fullscreen-btn {
  position: absolute;
  bottom: var(--spacing-md);
  left: var(--spacing-md);
  background: rgba(0,0,0,0.7);
  color: var(--white);
  border: none;
  border-radius: var(--radius-sm);
  padding: var(--spacing-sm) var(--spacing-md);
  cursor: pointer;
  transition: background 0.3s;
  backdrop-filter: blur(4px);
}

.fullscreen-btn:hover {
  background: rgba(0,0,0,0.9);
}

/* === Course Actions === */
.course-actions {
  display: flex;
  gap: var(--spacing-md);
  margin-top: var(--spacing-lg);
  flex-wrap: wrap;
}

.course-actions button {
  flex: 1;
  min-width: 120px;
  padding: var(--spacing-md);
  border: none;
  border-radius: var(--radius-md);
  background: var(--gray-light);
  color: var(--dark);
  font-family: var(--font-primary);
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: var(--spacing-sm);
}

.copy-btn:hover { background: var(--gold-light); }
.share-btn:hover { background: #4CAF50; color: white; }
.download-btn:hover { background: #2196F3; color: white; }

/* === Sortable Lessons === */
.sortable-lessons {
  margin: var(--spacing-xl) 0;
}

.lesson-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: var(--spacing-lg);
  background: var(--white);
  border: 2px solid transparent;
  border-radius: var(--radius-md);
  margin-bottom: var(--spacing-md);
  cursor: move;
  transition: all 0.3s;
  user-select: none;
}

.lesson-item:hover {
  border-color: var(--gold);
  transform: translateX(4px);
}

.lesson-item.dragging {
  opacity: 0.5;
  background: var(--gray-light);
}

.drag-handle {
  color: var(--gray);
  font-size: 1.5rem;
  padding: var(--spacing-sm);
  cursor: move;
}

/* === FAQ Section === */
.faq-section {
  margin: var(--spacing-xl) 0;
}

.faq-item {
  margin-bottom: var(--spacing-md);
  border: 1px solid rgba(0,0,0,0.1);
  border-radius: var(--radius-md);
  overflow: hidden;
}

.faq-item summary {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: var(--spacing-lg);
  background: var(--gray-light);
  cursor: pointer;
  list-style: none;
  font-weight: 600;
  transition: background 0.3s;
}

.faq-item summary::-webkit-details-marker {
  display: none;
}

.faq-item summary:hover {
  background: var(--gold-light);
}

.details-icon {
  transition: transform 0.3s;
}

.faq-item[open] .details-icon {
  transform: rotate(180deg);
}

.faq-content {
  padding: var(--spacing-lg);
  background: var(--white);
  border-top: 1px solid rgba(0,0,0,0.1);
  animation: slideDown 0.3s ease;
}

@keyframes slideDown {
  from {
    opacity: 0;
    transform: translateY(-10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* === Forms === */
.advanced-form {
  max-width: 800px;
  margin: 0 auto;
}

.form-group {
  margin-bottom: var(--spacing-lg);
}

.form-group label {
  display: block;
  margin-bottom: var(--spacing-sm);
  font-weight: 600;
  color: var(--dark);
}

.form-group input,
.form-group select,
.form-group textarea {
  width: 100%;
  padding: var(--spacing-md);
  border: 2px solid var(--gray-light);
  border-radius: var(--radius-md);
  font-family: var(--font-primary);
  font-size: 1rem;
  transition: border-color 0.3s;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
  outline: none;
  border-color: var(--gold);
  box-shadow: 0 0 0 3px rgba(212, 175, 55, 0.1);
}

.form-help {
  margin-top: var(--spacing-xs);
  font-size: 0.875rem;
  color: var(--gray);
}

/* Range Input Styling */
.range-container {
  position: relative;
  padding: var(--spacing-md) 0;
}

input[type="range"] {
  -webkit-appearance: none;
  width: 100%;
  height: 8px;
  background: var(--gray-light);
  border-radius: 4px;
  outline: none;
}

input[type="range"]::-webkit-slider-thumb {
  -webkit-appearance: none;
  width: 24px;
  height: 24px;
  background: var(--gold);
  border-radius: 50%;
  cursor: pointer;
  border: 3px solid var(--white);
  box-shadow: var(--shadow-sm);
}

output {
  position: absolute;
  top: 0;
  right: 0;
  background: var(--gold);
  color: var(--dark);
  padding: var(--spacing-xs) var(--spacing-sm);
  border-radius: var(--radius-sm);
  font-weight: bold;
}

/* === Live Regions === */
.live-regions {
  position: fixed;
  top: 20px;
  right: 20px;
  z-index: 9999;
}

.notification {
  padding: var(--spacing-md) var(--spacing-lg);
  margin-bottom: var(--spacing-sm);
  border-radius: var(--radius-md);
  color: var(--white);
  animation: slideInRight 0.3s ease;
  box-shadow: var(--shadow-lg);
  max-width: 350px;
}

.notification-info { background: #2196F3; }
.notification-success { background: #4CAF50; }
.notification-warning { background: #FF9800; }
.notification-error { background: #F44336; }

@keyframes slideInRight {
  from {
    transform: translateX(100%);
    opacity: 0;
  }
  to {
    transform: translateX(0);
    opacity: 1;
  }
}

/* === Dialogs === */
dialog {
  border: none;
  border-radius: var(--radius-lg);
  padding: 0;
  max-width: 90vw;
  width: 500px;
  box-shadow: var(--shadow-lg);
  animation: dialogFadeIn 0.3s ease;
}

dialog::backdrop {
  background: rgba(0, 0, 0, 0.5);
  backdrop-filter: blur(4px);
}

@keyframes dialogFadeIn {
  from {
    opacity: 0;
    transform: scale(0.9) translateY(20px);
  }
  to {
    opacity: 1;
    transform: scale(1) translateY(0);
  }
}

.dialog-header {
  padding: var(--spacing-xl);
  background: var(--dark);
  color: var(--white);
  border-radius: var(--radius-lg) var(--radius-lg) 0 0;
}

.dialog-form {
  padding: var(--spacing-xl);
}

.dialog-actions {
  display: flex;
  gap: var(--spacing-md);
  margin-top: var(--spacing-xl);
  justify-content: flex-end;
}

/* === Custom Elements === */
content-card {
  display: block;
  margin-bottom: var(--spacing-lg);
}

.content-card {
  background: var(--white);
  border-radius: var(--radius-lg);
  padding: var(--spacing-xl);
  box-shadow: var(--shadow-md);
  transition: all 0.3s;
}

.content-card:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-lg);
}

/* === Loading Animation === */
.spinner circle {
  transform-origin: 50% 50%;
  transform: rotate(-90deg);
}

.spinner text {
  font-family: var(--font-primary);
  animation: pulse 1s ease-in-out infinite;
}

@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}

/* === Footer === */
.main-footer {
  background: var(--dark);
  color: var(--white);
  padding: var(--spacing-xl);
  margin-top: var(--spacing-xl);
  padding-bottom: calc(var(--spacing-xl) + var(--safe-area-bottom));
}

.footer-contact {
  margin-bottom: var(--spacing-xl);
}

.footer-nav ul {
  display: flex;
  list-style: none;
  gap: var(--spacing-lg);
  margin-bottom: var(--spacing-xl);
}

.footer-nav a {
  color: var(--white);
  text-decoration: none;
  opacity: 0.8;
  transition: opacity 0.3s;
}

.footer-nav a:hover {
  opacity: 1;
  text-decoration: underline;
}

.copyright {
  text-align: center;
  padding-top: var(--spacing-lg);
  border-top: 1px solid rgba(255,255,255,0.1);
  opacity: 0.7;
}

/* === Reading Mode === */
.reading-mode {
  --font-primary: 'Cairo', serif;
  --reading-line-height: 1.8;
  background: var(--reading-bg);
  color: var(--reading-color);
}

.reading-mode .main-header,
.reading-mode .main-footer,
.reading-mode .course-actions {
  opacity: 0.2;
  transition: opacity 0.3s;
}

.reading-mode .main-header:hover,
.reading-mode .main-footer:hover,
.reading-mode .course-actions:hover {
  opacity: 1;
}

/* === Connection Status === */
[data-connection="offline"] .online-only {
  display: none;
}

.connection-status {
  position: fixed;
  top: 70px;
  right: 20px;
  padding: var(--spacing-md);
  border-radius: var(--radius-md);
  z-index: 9998;
  animation: slideInRight 0.3s ease;
}

.connection-status.online {
  background: #4CAF50;
  color: white;
}

.connection-status.offline {
  background: #F44336;
  color: white;
}

/* === Responsive Design === */
@media (max-width: 768px) {
  html {
    font-size: 14px;
  }
  
  .main-header {
    flex-direction: column;
    gap: var(--spacing-md);
  }
  
  .main-nav ul {
    flex-direction: column;
    text-align: center;
  }
  
  .hero {
    height: 40vh;
    min-height: 300px;
  }
  
  .tabs-container {
    flex-wrap: nowrap;
    overflow-x: auto;
  }
  
  .tab {
    min-width: 100px;
    padding: var(--spacing-md);
  }
  
  .course-actions {
    flex-direction: column;
  }
  
  .course-actions button {
    width: 100%;
  }
  
  .lesson-item {
    flex-direction: column;
    text-align: center;
    gap: var(--spacing-md);
  }
  
  dialog {
    width: 95vw;
    max-width: 95vw;
  }
  
  .footer-nav ul {
    flex-direction: column;
    gap: var(--spacing-md);
  }
}

@media (max-width: 480px) {
  .tab-panel {
    padding: var(--spacing-md);
  }
  
  .course-card {
    padding: var(--spacing-md);
  }
  
  .dialog-header,
  .dialog-form {
    padding: var(--spacing-md);
  }
}

/* === Print Styles === */
@media print {
  .main-header,
  .course-actions,
  .footer-nav,
  .pwa-install {
    display: none;
  }
  
  body {
    color: #000;
    background: #fff;
  }
  
  .course-card {
    break-inside: avoid;
    box-shadow: none;
    border: 1px solid #000;
  }
  
  a {
    color: #000;
    text-decoration: underline;
  }
  
  a[href]::after {
    content: " (" attr(href) ")";
  }
}