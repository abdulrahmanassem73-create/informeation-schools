touch manifest.webmanifest{
  "name": "منصة عبد الرحمن عاصم التعليمية",
  "short_name": "منصة عاصم",
  "description": "نظام تعليمي متكامل بأحدث تقنيات الويب",
  "start_url": "/",
  "display": "standalone",
  "orientation": "portrait",
  "theme_color": "#D4AF37",
  "background_color": "#1a1a1a",
  "scope": "/",
  "lang": "ar",
  "dir": "rtl",
  
  "icons": [
    {
      "src": "/icons/icon-72x72.png",
      "sizes": "72x72",
      "type": "image/png",
      "purpose": "any"
    },
    {
      "src": "/icons/icon-96x96.png",
      "sizes": "96x96",
      "type": "image/png",
      "purpose": "any"
    },
    {
      "src": "/icons/icon-128x128.png",
      "sizes": "128x128",
      "type": "image/png",
      "purpose": "any"
    },
    {
      "src": "/icons/icon-144x144.png",
      "sizes": "144x144",
      "type": "image/png",
      "purpose": "any"
    },
    {
      "src": "/icons/icon-152x152.png",
      "sizes": "152x152",
      "type": "image/png",
      "purpose": "any"
    },
    {
      "src": "/icons/icon-192x192.png",
      "sizes": "192x192",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "/icons/icon-384x384.png",
      "sizes": "384x384",
      "type": "image/png",
      "purpose": "any"
    },
    {
      "src": "/icons/icon-512x512.png",
      "sizes": "512x512",
      "type": "image/png",
      "purpose": "any"
    }
  ],
  
  "screenshots": [
    {
      "src": "/screenshots/desktop.png",
      "sizes": "1280x720",
      "type": "image/png",
      "form_factor": "wide"
    },
    {
      "src": "/screenshots/mobile.png",
      "sizes": "750x1334",
      "type": "image/png",
      "form_factor": "narrow"
    }
  ],
  
  "shortcuts": [
    {
      "name": "إنشاء محتوى جديد",
      "short_name": "محتوى جديد",
      "description": "إضافة محتوى تعليمي جديد",
      "url": "/content/new",
      "icons": [
        {
          "src": "/icons/add-icon.png",
          "sizes": "96x96"
        }
      ]
    },
    {
      "name": "عرض الدروس",
      "short_name": "الدروس",
      "description": "تصفح جميع الدروس المتاحة",
      "url": "/lessons"
    },
    {
      "name": "لوحة التحكم",
      "short_name": "التحكم",
      "description": "إدارة المنصة والإحصائيات",
      "url": "/dashboard"
    }
  ],
  
  "categories": [
    "education",
    "productivity",
    "utilities"
  ],
  
  "related_applications": [],
  
  "prefer_related_applications": false,
  
  "protocol_handlers": [
    {
      "protocol": "web+aasim",
      "url": "/open?url=%s"
    }
  ],
  
  "share_target": {
    "action": "/share",
    "method": "POST",
    "enctype": "multipart/form-data",
    "params": {
      "title": "title",
      "text": "text",
      "url": "url",
      "files": [
        {
          "name": "files",
          "accept": [
            "image/*",
            "video/*",
            "audio/*",
            ".pdf",
            ".doc",
            ".docx"
          ]
        }
      ]
    }
  },
  
  "file_handlers": [
    {
      "action": "/open-file",
      "accept": {
        "application/pdf": [".pdf"],
        "application/msword": [".doc"],
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document": [".docx"]
      }
    }
  ],
  
  "handle_links": "preferred",
  
  "launch_handler": {
    "client_mode": ["focus-existing", "auto"]
  },
  
  "display_override": [
    "window-controls-overlay",
    "standalone"
  ],
  
  "edge_side_panel": {
    "preferred_width": 360
  }
}