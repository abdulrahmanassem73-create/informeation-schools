touch js/main.js// /js/main.js

// === State Manager ===
class StateManager {
  constructor() {
    this.state = {
      user: null,
      content: [],
      ui: {
        theme: localStorage.getItem('theme') || 'light',
        language: localStorage.getItem('language') || 'ar',
        readingMode: false,
        connection: navigator.onLine ? 'online' : 'offline'
      },
      offlineQueue: []
    };
    this.subscribers = [];
    this.init();
  }

  init() {
    // Load saved state
    const savedState = localStorage.getItem('appState');
    if (savedState) {
      this.state = { ...this.state, ...JSON.parse(savedState) };
    }
    
    // Apply theme
    this.applyTheme();
    
    // Listen for connection changes
    window.addEventListener('online', () => this.updateConnection('online'));
    window.addEventListener('offline', () => this.updateConnection('offline'));
  }

  subscribe(callback) {
    this.subscribers.push(callback);
    return () => {
      this.subscribers = this.subscribers.filter(cb => cb !== callback);
    };
  }

  setState(newState) {
    this.state = { ...this.state, ...newState };
    this.persistState();
    this.subscribers.forEach(cb => cb(this.state));
  }

  persistState() {
    // Don't save sensitive data
    const { user, ...persistableState } = this.state;
    localStorage.setItem('appState', JSON.stringify(persistableState));
  }

  applyTheme() {
    document.documentElement.setAttribute('data-theme', this.state.ui.theme);
    document.documentElement.setAttribute('lang', this.state.ui.language);
    document.documentElement.setAttribute('dir', this.state.ui.language === 'ar' ? 'rtl' : 'ltr');
  }

  updateConnection(status) {
    this.setState({
      ui: { ...this.state.ui, connection: status }
    });
    
    const connectionStatus = document.createElement('div');
    connectionStatus.className = `connection-status ${status}`;
    connectionStatus.textContent = status === 'online' 
      ? 'تم استعادة الاتصال بالإنترنت' 
      : 'أنت غير متصل بالإنترنت';
    
    document.body.appendChild(connectionStatus);
    
    setTimeout(() => connectionStatus.remove(), 3000);
  }

  addToOfflineQueue(request) {
    this.setState({
      offlineQueue: [...this.state.offlineQueue, request]
    });
    
    // Register background sync
    if ('serviceWorker' in navigator && 'SyncManager' in window) {
      navigator.serviceWorker.ready.then(registration => {
        registration.sync.register('sync-content');
      });
    }
  }
}

// === Reading Mode ===
class ReadingMode {
  constructor() {
    this.isActive = false;
    this.originalStyles = new Map();
    this.button = null;
    this.init();
  }

  init() {
    this.createButton();
    this.setupKeyboardShortcut();
  }

  createButton() {
    this.button = document.createElement('button');
    this.button.className = 'reading-mode-toggle';
    this.button.innerHTML = '<i class="fas fa-book-reader"></i>';
    this.button.setAttribute('aria-label', 'تفعيل وضع القراءة');
    this.button.title = 'وضع القراءة (Ctrl+R)';
    
    this.button.addEventListener('click', () => this.toggle());
    
    // Add to page
    const headerActions = document.querySelector('.header-actions');
    if (headerActions) {
      headerActions.appendChild(this.button);
    } else {
      document.querySelector('.main-header').appendChild(this.button);
    }
  }

  setupKeyboardShortcut() {
    document.addEventListener('keydown', (e) => {
      if ((e.ctrlKey || e.metaKey) && e.key === 'r' && !e.shiftKey) {
        e.preventDefault();
        this.toggle();
      }
    });
  }

  toggle() {
    this.isActive = !this.isActive;
    
    if (this.isActive) {
      this.enable();
      this.button.setAttribute('aria-label', 'تعطيل وضع القراءة');
      this.button.innerHTML = '<i class="fas fa-times"></i>';
    } else {
      this.disable();
      this.button.setAttribute('aria-label', 'تفعيل وضع القراءة');
      this.button.innerHTML = '<i class="fas fa-book-reader"></i>';
    }
  }

  enable() {
    document.body.classList.add('reading-mode');
    
    // Store original styles
    const elements = document.querySelectorAll('.course-card, article, section');
    elements.forEach(el => {
      this.originalStyles.set(el, {
        backgroundColor: el.style.backgroundColor,
        color: el.style.color,
        fontSize: el.style.fontSize,
        lineHeight: el.style.lineHeight
      });
      
      el.style.backgroundColor = '';
      el.style.color = '';
      el.style.fontSize = '';
      el.style.lineHeight = '';
    });
    
    // Update CSS variables
    document.documentElement.style.setProperty('--reading-font', 'serif');
    document.documentElement.style.setProperty('--reading-line-height', '1.8');
    document.documentElement.style.setProperty('--reading-bg', '#fefefe');
    document.documentElement.style.setProperty('--reading-color', '#333');
    
    showNotification('تم تفعيل وضع القراءة');
  }

  disable() {
    document.body.classList.remove('reading-mode');
    
    // Restore original styles
    this.originalStyles.forEach((styles, el) => {
      Object.entries(styles).forEach(([property, value]) => {
        if (value) {
          el.style[property] = value;
        } else {
          el.style.removeProperty(property);
        }
      });
    });
    
    // Reset CSS variables
    document.documentElement.style.removeProperty('--reading-font');
    document.documentElement.style.removeProperty('--reading-line-height');
    document.documentElement.style.removeProperty('--reading-bg');
    document.documentElement.style.removeProperty('--reading-color');
    
    showNotification('تم تعطيل وضع القراءة');
  }
}

// === Advanced Video Player ===
class AdvancedVideoPlayer {
  constructor(videoElement) {
    this.video = videoElement;
    this.speeds = [0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2];
    this.currentSpeed = 1;
    this.annotations = [];
    this.init();
  }

  init() {
    this.createControls();
    this.setupAnnotations();
    this.setupKeyboardControls();
  }

  createControls() {
    const controlsContainer = document.createElement('div');
    controlsContainer.className = 'video-controls-advanced';
    
    // Speed control
    const speedSelect = document.createElement('select');
    speedSelect.className = 'speed-select';
    speedSelect.setAttribute('aria-label', 'سرعة التشغيل');
    
    this.speeds.forEach(speed => {
      const option = document.createElement('option');
      option.value = speed;
      option.textContent = `${speed}x`;
      if (speed === 1) option.selected = true;
      speedSelect.appendChild(option);
    });
    
    speedSelect.addEventListener('change', (e) => {
      this.video.playbackRate = parseFloat(e.target.value);
      this.currentSpeed = parseFloat(e.target.value);
      showNotification(`سرعة التشغيل: ${e.target.value}x`);
    });
    
    // Skip buttons
    const skipBackward = this.createButton('رجوع 10 ثواني', 'fa-backward');
    const skipForward = this.createButton('تقدم 10 ثواني', 'fa-forward');
    
    skipBackward.addEventListener('click', () => this.skip(-10));
    skipForward.addEventListener('click', () => this.skip(10));
    
    controlsContainer.appendChild(speedSelect);
    controlsContainer.appendChild(skipBackward);
    controlsContainer.appendChild(skipForward);
    
    this.video.parentNode.insertBefore(controlsContainer, this.video.nextSibling);
  }

  createButton(label, icon) {
    const button = document.createElement('button');
    button.className = 'video-control-btn';
    button.setAttribute('aria-label', label);
    button.innerHTML = `<i class="fas ${icon}"></i>`;
    return button;
  }

  skip(seconds) {
    this.video.currentTime += seconds;
    showNotification(`${seconds > 0 ? 'تقدم' : 'رجوع'} ${Math.abs(seconds)} ثانية`);
  }

  setupAnnotations() {
    this.video.addEventListener('timeupdate', () => {
      const currentTime = this.video.currentTime;
      const annotation = this.annotations.find(a => 
        Math.abs(a.time - currentTime) < 0.5
      );
      
      if (annotation) {
        this.showAnnotation(annotation.text);
      }
    });
  }

  showAnnotation(text) {
    // Remove existing annotation
    const existing = document.querySelector('.video-annotation');
    if (existing) existing.remove();
    
    const annotation = document.createElement('div');
    annotation.className = 'video-annotation';
    annotation.textContent = text;
    annotation.setAttribute('role', 'alert');
    
    this.video.parentNode.appendChild(annotation);
    
    setTimeout(() => annotation.remove(), 3000);
  }

  setupKeyboardControls() {
    document.addEventListener('keydown', (e) => {
      if (document.activeElement === this.video) {
        switch(e.key) {
          case ' ':
            e.preventDefault();
            this.video.paused ? this.video.play() : this.video.pause();
            break;
          case 'ArrowRight':
            e.preventDefault();
            this.skip(5);
            break;
          case 'ArrowLeft':
            e.preventDefault();
            this.skip(-5);
            break;
          case 'f':
          case 'F':
            e.preventDefault();
            toggleFullscreen(this.video);
            break;
        }
      }
    });
  }

  addAnnotation(time, text) {
    this.annotations.push({ time, text });
  }
}

// === Swipe Gestures ===
class SwipeManager {
  constructor() {
    this.touchStartX = 0;
    this.touchStartY = 0;
    this.threshold = 50;
    this.init();
  }

  init() {
    document.addEventListener('touchstart', this.handleTouchStart.bind(this), { passive: true });
    document.addEventListener('touchend', this.handleTouchEnd.bind(this), { passive: true });
  }

  handleTouchStart(e) {
    this.touchStartX = e.changedTouches[0].screenX;
    this.touchStartY = e.changedTouches[0].screenY;
  }

  handleTouchEnd(e) {
    const touchEndX = e.changedTouches[0].screenX;
    const touchEndY = e.changedTouches[0].screenY;
    
    const diffX = touchEndX - this.touchStartX;
    const diffY = touchEndY - this.touchStartY;
    
    // Check if swipe is more horizontal than vertical
    if (Math.abs(diffX) > Math.abs(diffY) && Math.abs(diffX) > this.threshold) {
      const target = e.target.closest('.swipeable');
      if (target) {
        this.handleSwipe(target, diffX > 0 ? 'right' : 'left');
      }
    }
  }

  handleSwipe(element, direction) {
    if (direction === 'right') {
      // Swipe right - mark as completed
      element.classList.toggle('completed');
      showNotification('تم تمييز العنصر كمكتمل');
    } else {
      // Swipe left - show actions
      this.showSwipeActions(element);
    }
  }

  showSwipeActions(element) {
    const actions = document.createElement('div');
    actions.className = 'swipe-actions';
    actions.innerHTML = `
      <button onclick="deleteItem(this)"><i class="fas fa-trash"></i></button>
      <button onclick="editItem(this)"><i class="fas fa-edit"></i></button>
      <button onclick="shareItem(this)"><i class="fas fa-share"></i></button>
    `;
    
    element.appendChild(actions);
    
    // Auto-remove after 3 seconds
    setTimeout(() => actions.remove(), 3000);
  }
}

// === Performance Monitoring ===
class PerformanceMonitor {
  constructor() {
    this.metrics = {};
    this.init();
  }

  init() {
    if ('PerformanceObserver' in window) {
      this.setupObservers();
    }
    
    this.reportWebVitals();
  }

  setupObservers() {
    // Largest Contentful Paint
    const lcpObserver = new PerformanceObserver((list) => {
      const entries = list.getEntries();
      const lastEntry = entries[entries.length - 1];
      this.metrics.LCP = lastEntry.renderTime || lastEntry.loadTime;
      console.log('LCP:', this.metrics.LCP);
    });
    lcpObserver.observe({ entryTypes: ['largest-contentful-paint'] });

    // First Input Delay
    const fidObserver = new PerformanceObserver((list) => {
      const entries = list.getEntries();
      entries.forEach(entry => {
        this.metrics.FID = entry.processingStart - entry.startTime;
        console.log('FID:', this.metrics.FID);
      });
    });
    fidObserver.observe({ entryTypes: ['first-input'] });

    // Cumulative Layout Shift
    const clsObserver = new PerformanceObserver((list) => {
      let clsValue = 0;
      list.getEntries().forEach(entry => {
        if (!entry.hadRecentInput) {
          clsValue += entry.value;
        }
      });
      this.metrics.CLS = clsValue;
      console.log('CLS:', this.metrics.CLS);
    });
    clsObserver.observe({ entryTypes: ['layout-shift'] });
  }

  reportWebVitals() {
    if (typeof window.gtag === 'function') {
      // Send to Google Analytics
      Object.entries(this.metrics).forEach(([metric, value]) => {
        window.gtag('event', 'web_vitals', {
          event_category: 'Web Vitals',
          event_label: metric,
          value: Math.round(value),
          non_interaction: true,
        });
      });
    }
  }
}

// === Resource Manager ===
class ResourceManager {
  constructor() {
    this.observers = [];
    this.timeouts = [];
    this.intervals = [];
    this.listeners = new Map();
    this.init();
  }

  init() {
    // Clean up on page unload
    window.addEventListener('beforeunload', () => this.cleanup());
    
    // Monitor memory usage
    if ('memory' in performance) {
      setInterval(() => this.logMemoryUsage(), 60000);
    }
  }

  addEventListener(element, event, handler, options = {}) {
    element.addEventListener(event, handler, options);
    const key = `${element.id || element.className}-${event}`;
    this.listeners.set(key, { element, event, handler, options });
  }

  setTimeout(callback, delay, ...args) {
    const timeout = setTimeout(callback, delay, ...args);
    this.timeouts.push(timeout);
    return timeout;
  }

  setInterval(callback, delay, ...args) {
    const interval = setInterval(callback, delay, ...args);
    this.intervals.push(interval);
    return interval;
  }

  addObserver(observer) {
    this.observers.push(observer);
  }

  logMemoryUsage() {
    if ('memory' in performance) {
      const memory = performance.memory;
      console.log('Memory Usage:', {
        usedJSHeapSize: Math.round(memory.usedJSHeapSize / 1048576) + 'MB',
        totalJSHeapSize: Math.round(memory.totalJSHeapSize / 1048576) + 'MB',
        jsHeapSizeLimit: Math.round(memory.jsHeapSizeLimit / 1048576) + 'MB'
      });
    }
  }

  cleanup() {
    // Clear timeouts and intervals
    this.timeouts.forEach(timeout => clearTimeout(timeout));
    this.intervals.forEach(interval => clearInterval(interval));
    
    // Disconnect observers
    this.observers.forEach(observer => observer.disconnect());
    
    // Remove event listeners
    this.listeners.forEach(({ element, event, handler, options }) => {
      element.removeEventListener(event, handler, options);
    });
    
    // Clear arrays
    this.timeouts = [];
    this.intervals = [];
    this.observers = [];
    this.listeners.clear();
    
    console.log('تم تنظيف جميع الموارد');
  }
}

// === Initialize Application ===
class App {
  constructor() {
    this.stateManager = new StateManager();
    this.readingMode = new ReadingMode();
    this.swipeManager = new SwipeManager();
    this.performanceMonitor = new PerformanceMonitor();
    this.resourceManager = new ResourceManager();
    this.init();
  }

  init() {
    this.setupGlobalHelpers();
    this.setupVideoPlayers();
    this.setupForms();
    this.setupDialogs();
    this.setupDragAndDrop();
    this.setupServiceWorker();
    this.setupInstallPrompt();
    this.setupThemeToggle();
  }

  setupGlobalHelpers() {
    // Expose helpers to window
    window.copyCourseLink = copyCourseLink;
    window.shareCourse = shareCourse;
    window.toggleFullscreen = toggleFullscreen;
    window.showNotification = showNotification;
    window.app = this;
  }

  setupVideoPlayers() {
    document.querySelectorAll('video').forEach(video => {
      new AdvancedVideoPlayer(video);
    });
  }

  setupForms() {
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
      form.addEventListener('submit', this.handleFormSubmit.bind(this));
      
      // Real-time validation
      form.querySelectorAll('input, select, textarea').forEach(input => {
        input.addEventListener('input', (e) => this.validateField(e.target));
        input.addEventListener('blur', (e) => this.validateField(e.target));
      });
    });
  }

  handleFormSubmit(e) {
    e.preventDefault();
    const form = e.target;
    
    if (!form.checkValidity()) {
      this.showFormErrors(form);
      return;
    }
    
    const formData = new FormData(form);
    
    if (this.stateManager.state.ui.connection === 'offline') {
      // Save for later sync
      this.stateManager.addToOfflineQueue({
        url: form.action,
        method: form.method,
        data: Object.fromEntries(formData)
      });
      
      showNotification('تم حفظ المحتوى محلياً وسيتم مزامنته عند الاتصال', 'info');
    } else {
      this.submitForm(form, formData);
    }
  }

  async submitForm(form, formData) {
    const loadingStatus = document.getElementById('loadingStatus');
    if (loadingStatus) loadingStatus.hidden = false;
    
    try {
      const response = await fetch(form.action, {
        method: form.method,
        body: formData
      });
      
      if (response.ok) {
        showNotification('تم حفظ المحتوى بنجاح', 'success');
        form.reset();
        
        // Refresh content if needed
        if (form.id === 'contentForm') {
          this.refreshContent();
        }
      } else {
        throw new Error('فشل في الحفظ');
      }
    } catch (error) {
      showNotification('حدث خطأ أثناء الحفظ', 'error');
      console.error('Form submission error:', error);
    } finally {
      if (loadingStatus) loadingStatus.hidden = true;
    }
  }

  showFormErrors(form) {
    const invalidFields = form.querySelectorAll(':invalid');
    invalidFields.forEach(field => {
      field.classList.add('invalid');
      const errorMsg = field.nextElementSibling?.classList.contains('error-message') 
        ? field.nextElementSibling 
        : document.createElement('div');
      
      errorMsg.className = 'error-message';
      errorMsg.textContent = field.validationMessage;
      
      if (!field.nextElementSibling?.classList.contains('error-message')) {
        field.after(errorMsg);
      }
    });
    
    // Focus first invalid field
    if (invalidFields.length > 0) {
      invalidFields[0].focus();
    }
  }

  validateField(field) {
    field.classList.remove('invalid');
    const errorMsg = field.nextElementSibling?.classList.contains('error-message');
    if (errorMsg) errorMsg.remove();
    
    if (!field.validity.valid) {
      field.classList.add('invalid');
      const error = document.createElement('div');
      error.className = 'error-message';
      error.textContent = field.validationMessage;
      field.after(error);
    }
  }

  setupDialogs() {
    document.querySelectorAll('dialog').forEach(dialog => {
      // Close on backdrop click
      dialog.addEventListener('click', (e) => {
        if (e.target === dialog) {
          dialog.close();
        }
      });
    });
  }

  setupDragAndDrop() {
    const sortableList = document.getElementById('lessonOrder');
    if (!sortableList) return;
    
    let draggedItem = null;
    
    sortableList.addEventListener('dragstart', (e) => {
      if (e.target.classList.contains('lesson-item')) {
        draggedItem = e.target;
        e.target.classList.add('dragging');
        e.dataTransfer.effectAllowed = 'move';
        e.dataTransfer.setData('text/plain', e.target.dataset.lessonId);
      }
    });
    
    sortableList.addEventListener('dragover', (e) => {
      e.preventDefault();
      e.dataTransfer.dropEffect = 'move';
    });
    
    sortableList.addEventListener('drop', (e) => {
      e.preventDefault();
      if (draggedItem) {
        draggedItem.classList.remove('dragging');
        
        const afterElement = this.getDragAfterElement(sortableList, e.clientY);
        if (afterElement) {
          sortableList.insertBefore(draggedItem, afterElement);
        } else {
          sortableList.appendChild(draggedItem);
        }
        
        this.updateLessonOrder();
      }
    });
  }

  getDragAfterElement(container, y) {
    const draggableElements = [...container.querySelectorAll('.lesson-item:not(.dragging)')];
    
    return draggableElements.reduce((closest, child) => {
      const box = child.getBoundingClientRect();
      const offset = y - box.top - box.height / 2;
      
      if (offset < 0 && offset > closest.offset) {
        return { offset: offset, element: child };
      } else {
        return closest;
      }
    }, { offset: Number.NEGATIVE_INFINITY }).element;
  }

  updateLessonOrder() {
    const lessons = Array.from(document.querySelectorAll('.lesson-item'));
    const order = lessons.map(item => item.dataset.lessonId);
    
    // Save to state
    this.stateManager.setState({
      content: { ...this.stateManager.state.content, lessonOrder: order }
    });
    
    showNotification('تم تحديث ترتيب الدروس');
  }

  setupServiceWorker() {
    if ('serviceWorker' in navigator) {
      navigator.serviceWorker.register('/sw.js').then(
        registration => {
          console.log('ServiceWorker registration successful');
          
          // Check for updates
          registration.addEventListener('updatefound', () => {
            const newWorker = registration.installing;
            newWorker.addEventListener('statechange', () => {
              if (newWorker.state === 'installed' && navigator.serviceWorker.controller) {
                showNotification('يتوفر تحديث جديد للمنصة', 'info');
              }
            });
          });
        },
        error => {
          console.log('ServiceWorker registration failed:', error);
        }
      );
      
      // Listen for messages from service worker
      navigator.serviceWorker.addEventListener('message', event => {
        if (event.data.type === 'CACHE_UPDATED') {
          showNotification('تم تحديث المحتوى مؤخراً', 'info');
        }
      });
    }
  }

  setupInstallPrompt() {
    let deferredPrompt;
    const installButton = document.getElementById('installButton');
    
    window.addEventListener('beforeinstallprompt', (e) => {
      e.preventDefault();
      deferredPrompt = e;
      
      if (installButton) {
        installButton.hidden = false;
        
        installButton.addEventListener('click', async () => {
          installButton.hidden = true;
          deferredPrompt.prompt();
          
          const { outcome } = await deferredPrompt.userChoice;
          console.log(`User response: ${outcome}`);
          
          if (outcome === 'accepted') {
            showNotification('تم تثبيت التطبيق بنجاح', 'success');
          }
          
          deferredPrompt = null;
        });
      }
    });
    
    // Check if app is already installed
    window.addEventListener('appinstalled', () => {
      console.log('PWA installed');
      if (installButton) installButton.hidden = true;
    });
  }

  setupThemeToggle() {
    const themeToggle = document.createElement('button');
    themeToggle.className = 'theme-toggle';
    themeToggle.setAttribute('aria-label', 'تبديل السمة');
    themeToggle.innerHTML = '<i class="fas fa-moon"></i>';
    
    themeToggle.addEventListener('click', () => {
      const currentTheme = this.stateManager.state.ui.theme;
      const newTheme = currentTheme === 'light' ? 'dark' : 'light';
      
      this.stateManager.setState({
        ui: { ...this.stateManager.state.ui, theme: newTheme }
      });
      
      document.documentElement.setAttribute('data-theme', newTheme);
      themeToggle.innerHTML = newTheme === 'light' 
        ? '<i class="fas fa-moon"></i>' 
        : '<i class="fas fa-sun"></i>';
      
      showNotification(`تم التبديل إلى السمة ${newTheme === 'light' ? 'الفاتحة' : 'الداكنة'}`);
    });
    
    // Add to header
    const header = document.querySelector('.main-header');
    if (header) {
      const headerActions = header.querySelector('.header-actions') || document.createElement('div');
      headerActions.className = 'header-actions';
      headerActions.appendChild(themeToggle);
      header.appendChild(headerActions);
    }
  }

  refreshContent() {
    // Refresh content list
    const event = new CustomEvent('content-refresh');
    document.dispatchEvent(event);
  }
}

// === Global Helper Functions ===
function copyCourseLink(courseId) {
  const link = `${window.location.origin}/course/${courseId}`;
  navigator.clipboard.writeText(link)
    .then(() => showNotification('تم نسخ الرابط إلى الحافظة'))
    .catch(err => console.error('Failed to copy:', err));
}

async function shareCourse(courseId) {
  const shareData = {
    title: 'منصة عبد الرحمن عاصم التعليمية',
    text: 'تعلم مع هذا الدرس المميز',
    url: `${window.location.origin}/course/${courseId}`,
  };
  
  try {
    if (navigator.share && navigator.canShare(shareData)) {
      await navigator.share(shareData);
    } else {
      // Fallback: copy to clipboard
      await copyCourseLink(courseId);
    }
  } catch (err) {
    console.log('Error sharing:', err);
  }
}

function toggleFullscreen(element) {
  if (!document.fullscreenElement) {
    element.requestFullscreen().catch(err => {
      console.error(`Error attempting to enable fullscreen: ${err.message}`);
    });
  } else {
    document.exitFullscreen();
  }
}

function showNotification(message, type = 'info') {
  const notifications = document.getElementById('notifications') || createNotificationsContainer();
  const notification = document.createElement('div');
  notification.className = `notification notification-${type}`;
  notification.textContent = message;
  notification.setAttribute('role', 'alert');
  
  notifications.appendChild(notification);
  
  // Auto remove after 5 seconds
  setTimeout(() => {
    notification.style.opacity = '0';
    notification.style.transform = 'translateX(100%)';
    setTimeout(() => notification.remove(), 300);
  }, 5000);
}

function createNotificationsContainer() {
  const container = document.createElement('div');
  container.id = 'notifications';
  container.className = 'live-regions';
  container.setAttribute('aria-live', 'polite');
  container.setAttribute('aria-atomic', 'true');
  document.body.appendChild(container);
  return container;
}

// === Initialize App ===
document.addEventListener('DOMContentLoaded', () => {
  // Remove no-js class
  document.documentElement.classList.remove('no-js');
  document.documentElement.classList.add('js');
  
  // Initialize app
  const app = new App();
  window.app = app;
  
  // Set current year in copyright
  const yearElement = document.querySelector('time[datetime]');
  if (yearElement) {
    yearElement.textContent = new Date().getFullYear();
    yearElement.setAttribute('datetime', new Date().getFullYear());
  }
  
  // Update current time
  function updateCurrentTime() {
    const timeElement = document.getElementById('current-time');
    if (timeElement) {
      const now = new Date();
      timeElement.textContent = now.toLocaleTimeString('ar-SA');
    }
  }
  
  app.resourceManager.setInterval(updateCurrentTime, 1000);
  updateCurrentTime();
  
  console.log('منصة عبد الرحمن عاصم التعليمية - جاهزة للعمل!');
});